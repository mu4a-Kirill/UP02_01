namespace UP02_01_Bike
{
    /// <summary>
    /// Хранит сведения о пользователе текущего сеанса.
    /// </summary>
    public static class CurrentUser
    {
        /// <summary>
        /// Текущий пользователь или <c>null</c> для гостя.
        /// </summary>
        public static User User { get; private set; }

        /// <summary>
        /// Признак администратора.
        /// </summary>
        public static bool IsAdmin =>
            User?.Role?.RoleName == "Администратор";

        /// <summary>
        /// Признак менеджера.
        /// </summary>
        public static bool IsManager =>
            User?.Role?.RoleName == "Менеджер";

        /// <summary>
        /// Разрешает поиск, сортировку и фильтрацию товаров.
        /// </summary>
        public static bool CanUseProductTools => IsAdmin || IsManager;

        /// <summary>
        /// Разрешает просмотр заказов.
        /// </summary>
        public static bool CanViewOrders => IsAdmin || IsManager;

        /// <summary>
        /// Устанавливает пользователя после успешной авторизации.
        /// </summary>
        /// <param name="user">Найденный пользователь.</param>
        public static void SignIn(User user)
        {
            User = user;
        }

        /// <summary>
        /// Завершает текущий сеанс.
        /// </summary>
        public static void SignOut()
        {
            User = null;
        }
    }
}