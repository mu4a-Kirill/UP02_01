using System;
using System.Data.Entity;
using System.Linq;
using System.Windows;
using System.Windows.Controls;

namespace UP02_01_Bike.Pages
{
    /// <summary>
    /// Страница входа пользователя и перехода в гостевой режим.
    /// </summary>
    public partial class AuthPage : Page
    {
        /// <summary>Инициализирует страницу авторизации.</summary>
        public AuthPage()
        {
            InitializeComponent();
        }

        private void LoginButton_Click(
            object sender, RoutedEventArgs e)
        {
            string login = LoginTextBox.Text.Trim();
            string password = PasswordBox.Password;

            if (string.IsNullOrWhiteSpace(login) ||
                string.IsNullOrWhiteSpace(password))
            {
                MessageHelper.Warning("Введите логин и пароль.");
                return;
            }

            try
            {
                using (UP02_01_BikeDBEntities db = AppDb.CreateContext())
                {
                    User user = db.Users
                        .Include(u => u.Role)
                        .FirstOrDefault(u =>
                            u.Login == login &&
                            u.Password == password);

                    if (user == null)
                    {
                        MessageHelper.Warning(
                            "Пользователь с такими данными не найден. " +
                            "Проверьте логин и пароль.");
                        return;
                    }

                    CurrentUser.SignIn(user);
                    NavigationService?.Navigate(new ProductsPage());
                }
            }
            catch (Exception ex)
            {
                MessageHelper.Error(
                    "Не удалось подключиться к базе данных.\n" +
                    ex.GetBaseException().Message);
            }
        }

        private void GuestButton_Click(
            object sender, RoutedEventArgs e)
        {
            CurrentUser.SignOut();
            NavigationService?.Navigate(new ProductsPage());
        }
    }
}