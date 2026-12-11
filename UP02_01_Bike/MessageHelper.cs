using System.Windows;

namespace UP02_01_Bike
{
    /// <summary>
    /// Предоставляет единые сообщения обратной связи.
    /// </summary>
    public static class MessageHelper
    {
        /// <summary>Выводит информационное сообщение.</summary>
        public static void Information(string message)
        {
            MessageBox.Show(message, "Информация",
                MessageBoxButton.OK, MessageBoxImage.Information);
        }

        /// <summary>Выводит предупреждение.</summary>
        public static void Warning(string message)
        {
            MessageBox.Show(message, "Внимание",
                MessageBoxButton.OK, MessageBoxImage.Warning);
        }

        /// <summary>Выводит сообщение об ошибке.</summary>
        public static void Error(string message)
        {
            MessageBox.Show(message, "Ошибка",
                MessageBoxButton.OK, MessageBoxImage.Error);
        }

        /// <summary>
        /// Запрашивает подтверждение необратимого действия.
        /// </summary>
        /// <returns>Результат выбора пользователя.</returns>
        public static MessageBoxResult Confirm(string message)
        {
            return MessageBox.Show(message, "Подтверждение",
                MessageBoxButton.YesNo, MessageBoxImage.Question);
        }
    }
}