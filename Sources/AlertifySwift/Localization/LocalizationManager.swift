import SwiftUI
import Foundation

/// Supported languages for AlertifySwift
public enum AlertifyLanguage: String, CaseIterable {
    case english = "en"
    case french = "fr"
    case spanish = "es"
    case german = "de"
    case russian = "ru"
    
    public var displayName: String {
        switch self {
        case .english: return "English"
        case .french: return "Français"
        case .spanish: return "Español"
        case .german: return "Deutsch"
        case .russian: return "Русский"
        }
    }
    
    public var nativeName: String {
        switch self {
        case .english: return "English"
        case .french: return "Français"
        case .spanish: return "Español"
        case .german: return "Deutsch"
        case .russian: return "Русский"
        }
    }
}

/// Localization manager for AlertifySwift
public class LocalizationManager: ObservableObject {
    public static let shared = LocalizationManager()
    
    @Published public var currentLanguage: AlertifyLanguage = .english
    
    private var translations: [AlertifyLanguage: [String: String]] = [:]
    
    private init() {
        loadTranslations()
    }
    
    /// Set the current language
    public func setLanguage(_ language: AlertifyLanguage) {
        currentLanguage = language
        UserDefaults.standard.set(language.rawValue, forKey: "AlertifySwift_Language")
    }
    
    /// Get localized string for current language
    public func localizedString(for key: String) -> String {
        return translations[currentLanguage]?[key] ?? translations[.english]?[key] ?? key
    }
    
    /// Load all translations
    private func loadTranslations() {
        // English (default)
        translations[.english] = [
            // Common
            "ok": "OK",
            "cancel": "Cancel",
            "confirm": "Confirm",
            "delete": "Delete",
            "yes": "Yes",
            "no": "No",
            
            // Success messages
            "success": "Success!",
            "success_profile_updated": "Profile updated successfully!",
            "success_changes_saved": "Your changes have been saved successfully.",
            "success_operation_completed": "Your operation completed successfully.",
            "success_item_deleted": "Item deleted successfully!",
            "success_account_deleted": "Account deleted",
            "success_loading_complete": "Loading complete!",
            "success_all_done": "All done! 🎉",
            
            // Error messages
            "error": "Error",
            "error_something_wrong": "Something went wrong!",
            "error_try_again": "Something went wrong. Please try again.",
            
            // Warning messages
            "warning": "Warning",
            "warning_check_input": "Please check your input",
            "warning_check_input_proceed": "Please check your input before proceeding.",
            
            // Info messages
            "info": "Information",
            "info_message": "This is an informational message.",
            "info_banner_message": "This is an informational banner message.",
            "info_process_finished": "Process finished",
            
            // Confirmation messages
            "confirm_delete_item": "Delete Item",
            "confirm_delete_message": "Are you sure you want to delete this item? This action cannot be undone.",
            "confirm_delete_account": "Delete Account",
            "confirm_delete_account_message": "This will permanently delete your account and all data.",
            
            // Loading states
            "loading": "Loading...",
            "processing": "Processing...",
            
            // Toast messages
            "toast_success": "Success! Your changes have been saved.",
            "toast_error": "Error! Something went wrong.",
            "toast_warning": "Warning! Please check your input.",
            "toast_info": "Info: This is an informational message."
        ]
        
        // French
        translations[.french] = [
            // Common
            "ok": "OK",
            "cancel": "Annuler",
            "confirm": "Confirmer",
            "delete": "Supprimer",
            "yes": "Oui",
            "no": "Non",
            
            // Success messages
            "success": "Succès !",
            "success_profile_updated": "Profil mis à jour avec succès !",
            "success_changes_saved": "Vos modifications ont été sauvegardées avec succès.",
            "success_operation_completed": "Votre opération s'est terminée avec succès.",
            "success_item_deleted": "Élément supprimé avec succès !",
            "success_account_deleted": "Compte supprimé",
            "success_loading_complete": "Chargement terminé !",
            "success_all_done": "Tout est fait ! 🎉",
            
            // Error messages
            "error": "Erreur",
            "error_something_wrong": "Quelque chose s'est mal passé !",
            "error_try_again": "Quelque chose s'est mal passé. Veuillez réessayer.",
            
            // Warning messages
            "warning": "Avertissement",
            "warning_check_input": "Veuillez vérifier votre saisie",
            "warning_check_input_proceed": "Veuillez vérifier votre saisie avant de continuer.",
            
            // Info messages
            "info": "Information",
            "info_message": "Ceci est un message informatif.",
            "info_banner_message": "Ceci est un message de bannière informatif.",
            "info_process_finished": "Processus terminé",
            
            // Confirmation messages
            "confirm_delete_item": "Supprimer l'élément",
            "confirm_delete_message": "Êtes-vous sûr de vouloir supprimer cet élément ? Cette action ne peut pas être annulée.",
            "confirm_delete_account": "Supprimer le compte",
            "confirm_delete_account_message": "Cela supprimera définitivement votre compte et toutes les données.",
            
            // Loading states
            "loading": "Chargement...",
            "processing": "Traitement...",
            
            // Toast messages
            "toast_success": "Succès ! Vos modifications ont été sauvegardées.",
            "toast_error": "Erreur ! Quelque chose s'est mal passé.",
            "toast_warning": "Avertissement ! Veuillez vérifier votre saisie.",
            "toast_info": "Info : Ceci est un message informatif."
        ]
        
        // Spanish
        translations[.spanish] = [
            // Common
            "ok": "OK",
            "cancel": "Cancelar",
            "confirm": "Confirmar",
            "delete": "Eliminar",
            "yes": "Sí",
            "no": "No",
            
            // Success messages
            "success": "¡Éxito!",
            "success_profile_updated": "¡Perfil actualizado exitosamente!",
            "success_changes_saved": "Tus cambios se han guardado exitosamente.",
            "success_operation_completed": "Tu operación se completó exitosamente.",
            "success_item_deleted": "¡Elemento eliminado exitosamente!",
            "success_account_deleted": "Cuenta eliminada",
            "success_loading_complete": "¡Carga completada!",
            "success_all_done": "¡Todo listo! 🎉",
            
            // Error messages
            "error": "Error",
            "error_something_wrong": "¡Algo salió mal!",
            "error_try_again": "Algo salió mal. Por favor, inténtalo de nuevo.",
            
            // Warning messages
            "warning": "Advertencia",
            "warning_check_input": "Por favor, verifica tu entrada",
            "warning_check_input_proceed": "Por favor, verifica tu entrada antes de proceder.",
            
            // Info messages
            "info": "Información",
            "info_message": "Este es un mensaje informativo.",
            "info_banner_message": "Este es un mensaje de banner informativo.",
            "info_process_finished": "Proceso terminado",
            
            // Confirmation messages
            "confirm_delete_item": "Eliminar elemento",
            "confirm_delete_message": "¿Estás seguro de que quieres eliminar este elemento? Esta acción no se puede deshacer.",
            "confirm_delete_account": "Eliminar cuenta",
            "confirm_delete_account_message": "Esto eliminará permanentemente tu cuenta y todos los datos.",
            
            // Loading states
            "loading": "Cargando...",
            "processing": "Procesando...",
            
            // Toast messages
            "toast_success": "¡Éxito! Tus cambios se han guardado.",
            "toast_error": "¡Error! Algo salió mal.",
            "toast_warning": "¡Advertencia! Por favor, verifica tu entrada.",
            "toast_info": "Info: Este es un mensaje informativo."
        ]
        
        // German
        translations[.german] = [
            // Common
            "ok": "OK",
            "cancel": "Abbrechen",
            "confirm": "Bestätigen",
            "delete": "Löschen",
            "yes": "Ja",
            "no": "Nein",
            
            // Success messages
            "success": "Erfolg!",
            "success_profile_updated": "Profil erfolgreich aktualisiert!",
            "success_changes_saved": "Ihre Änderungen wurden erfolgreich gespeichert.",
            "success_operation_completed": "Ihre Operation wurde erfolgreich abgeschlossen.",
            "success_item_deleted": "Element erfolgreich gelöscht!",
            "success_account_deleted": "Konto gelöscht",
            "success_loading_complete": "Laden abgeschlossen!",
            "success_all_done": "Alles erledigt! 🎉",
            
            // Error messages
            "error": "Fehler",
            "error_something_wrong": "Etwas ist schiefgelaufen!",
            "error_try_again": "Etwas ist schiefgelaufen. Bitte versuchen Sie es erneut.",
            
            // Warning messages
            "warning": "Warnung",
            "warning_check_input": "Bitte überprüfen Sie Ihre Eingabe",
            "warning_check_input_proceed": "Bitte überprüfen Sie Ihre Eingabe, bevor Sie fortfahren.",
            
            // Info messages
            "info": "Information",
            "info_message": "Dies ist eine informative Nachricht.",
            "info_banner_message": "Dies ist eine informative Banner-Nachricht.",
            "info_process_finished": "Prozess beendet",
            
            // Confirmation messages
            "confirm_delete_item": "Element löschen",
            "confirm_delete_message": "Sind Sie sicher, dass Sie dieses Element löschen möchten? Diese Aktion kann nicht rückgängig gemacht werden.",
            "confirm_delete_account": "Konto löschen",
            "confirm_delete_account_message": "Dies wird Ihr Konto und alle Daten dauerhaft löschen.",
            
            // Loading states
            "loading": "Laden...",
            "processing": "Verarbeitung...",
            
            // Toast messages
            "toast_success": "Erfolg! Ihre Änderungen wurden gespeichert.",
            "toast_error": "Fehler! Etwas ist schiefgelaufen.",
            "toast_warning": "Warnung! Bitte überprüfen Sie Ihre Eingabe.",
            "toast_info": "Info: Dies ist eine informative Nachricht."
        ]
        
        // Russian
        translations[.russian] = [
            // Common
            "ok": "ОК",
            "cancel": "Отмена",
            "confirm": "Подтвердить",
            "delete": "Удалить",
            "yes": "Да",
            "no": "Нет",
            
            // Success messages
            "success": "Успех!",
            "success_profile_updated": "Профиль успешно обновлен!",
            "success_changes_saved": "Ваши изменения были успешно сохранены.",
            "success_operation_completed": "Ваша операция была успешно завершена.",
            "success_item_deleted": "Элемент успешно удален!",
            "success_account_deleted": "Аккаунт удален",
            "success_loading_complete": "Загрузка завершена!",
            "success_all_done": "Все готово! 🎉",
            
            // Error messages
            "error": "Ошибка",
            "error_something_wrong": "Что-то пошло не так!",
            "error_try_again": "Что-то пошло не так. Пожалуйста, попробуйте снова.",
            
            // Warning messages
            "warning": "Предупреждение",
            "warning_check_input": "Пожалуйста, проверьте ваш ввод",
            "warning_check_input_proceed": "Пожалуйста, проверьте ваш ввод перед продолжением.",
            
            // Info messages
            "info": "Информация",
            "info_message": "Это информационное сообщение.",
            "info_banner_message": "Это информационное сообщение баннера.",
            "info_process_finished": "Процесс завершен",
            
            // Confirmation messages
            "confirm_delete_item": "Удалить элемент",
            "confirm_delete_message": "Вы уверены, что хотите удалить этот элемент? Это действие нельзя отменить.",
            "confirm_delete_account": "Удалить аккаунт",
            "confirm_delete_account_message": "Это навсегда удалит ваш аккаунт и все данные.",
            
            // Loading states
            "loading": "Загрузка...",
            "processing": "Обработка...",
            
            // Toast messages
            "toast_success": "Успех! Ваши изменения сохранены.",
            "toast_error": "Ошибка! Что-то пошло не так.",
            "toast_warning": "Предупреждение! Пожалуйста, проверьте ваш ввод.",
            "toast_info": "Инфо: Это информационное сообщение."
        ]
        
        // Load saved language preference
        if let savedLanguage = UserDefaults.standard.string(forKey: "AlertifySwift_Language"),
           let language = AlertifyLanguage(rawValue: savedLanguage) {
            currentLanguage = language
        }
    }
}

/// Convenience extension for easy access to localized strings
public extension LocalizationManager {
    /// Get localized string with key
    func string(_ key: String) -> String {
        return localizedString(for: key)
    }
}
