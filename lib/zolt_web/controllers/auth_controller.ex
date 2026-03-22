defmodule ZoltWeb.AuthController do
  use ZoltWeb, :controller
  use AshAuthentication.Phoenix.Controller

  def success(conn, activity, user, _token) do
    return_to = get_session(conn, :return_to) || ~p"/dashboard"

    message =
      case activity do
        {:confirm_new_user, :confirm} -> "Your email address has now been confirmed"
        {:password, :reset} -> "Your password has successfully been reset"
        _ -> "You are now signed in"
      end

    conn
    |> delete_session(:return_to)
    |> store_in_session(user)
    # If your resource has a different name, update the assign name here (i.e :current_admin)
    |> assign(:current_user, user)
    |> put_flash(:info, message)
    |> redirect(to: return_to)
  end

  def failure(conn, activity, reason) do
    message =
      case {activity, reason} do
        {_,
         %AshAuthentication.Errors.AuthenticationFailed{
           caused_by: %Ash.Error.Forbidden{
             errors: [%AshAuthentication.Errors.CannotConfirmUnconfirmedUser{}]
           }
         }} ->
          "Please confirm your email address before signing in."

        {_, %AshAuthentication.Errors.AuthenticationFailed{caused_by: caused_by}} ->
          if Application.get_env(:zolt, :dev_routes) do
            "Authentication failed: #{Exception.message(caused_by)}"
          else
            "Authentication failed. Please try again."
          end

        _ ->
          if Application.get_env(:zolt, :dev_routes) do
            "Authentication failed: #{inspect(reason)}"
          else
            "Authentication failed. Please try again."
          end
      end

    conn
    |> put_flash(:error, message)
    |> redirect(to: ~p"/")
  end

  def sign_out(conn, _params) do
    return_to = get_session(conn, :return_to) || ~p"/"

    conn
    |> clear_session(:zolt)
    |> put_flash(:info, "You are now signed out")
    |> redirect(to: return_to)
  end
end
