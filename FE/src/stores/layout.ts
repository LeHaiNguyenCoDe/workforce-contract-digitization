import { defineStore } from 'pinia';

const STORAGE_KEY = 'layout-settings';

const getInitialState = () => {
  const saved = localStorage.getItem(STORAGE_KEY);
  const defaults = {
    layoutType: 'vertical',
    layoutWidth: 'fluid',
    sidebarSize: 'lg',
    topbar: 'light',
    mode: 'light',
    position: 'fixed',
    sidebarView: 'default',
    sidebarColor: 'gradient',
    sidebarImage: 'img-1',
    sidebarUserProfile: true,
    preloader: 'disable',
    visibility: 'show',
    layoutTheme: 'default',
    themeColor: 'default',
    isMarketplaceSidebarOpen: false,
    isMarketplaceCartOpen: false,
    isMarketplaceUserOpen: false
  };

  if (saved) {
    try {
      return { ...defaults, ...JSON.parse(saved) };
    } catch (e) {
      return defaults;
    }
  }
  return defaults;
};

let saveTimeout: any = null;

export const useLayoutStore = defineStore('layout', {
  state: () => getInitialState(),
  actions: {
    saveToStorage() {
      if (saveTimeout) clearTimeout(saveTimeout);
      saveTimeout = setTimeout(() => {
        const stateToSave = { ...this.$state };
        // Don't persist UI-only toggle states
        delete (stateToSave as any).isMarketplaceSidebarOpen;
        delete (stateToSave as any).isMarketplaceCartOpen;
        delete (stateToSave as any).isMarketplaceUserOpen;
        localStorage.setItem(STORAGE_KEY, JSON.stringify(stateToSave));
        saveTimeout = null;
      }, 500); // 500ms debounce
    },
    changeLayoutType(layoutType: string) {
      this.layoutType = layoutType;
      document.body.removeAttribute("style");
      this.saveToStorage();
    },
    changeLayoutWidth(layoutWidth: string) {
      this.layoutWidth = layoutWidth;
      this.saveToStorage();
    },
    changeSidebarSize(sidebarSize: string) {
      this.sidebarSize = sidebarSize;
      this.saveToStorage();
    },
    changeTopbar(topbar: string) {
      this.topbar = topbar;
      this.saveToStorage();
    },
    changeMode(mode: string) {
      this.mode = mode;
      if (mode === 'dark') {
        this.sidebarColor = 'gradient';
      }
      this.saveToStorage();
    },
    changePosition(position: string) {
      this.position = position;
      this.saveToStorage();
    },
    changeSidebarView(sidebarView: string) {
      this.sidebarView = sidebarView;
      this.saveToStorage();
    },
    changeSidebarColor(sidebarColor: string) {
      this.sidebarColor = sidebarColor;
      this.saveToStorage();
    },
    changeSidebarImage(sidebarImage: string) {
      this.sidebarImage = sidebarImage;
      this.saveToStorage();
    },
    changeSidebarUserProfile(sidebarUserProfile: boolean) {
      this.sidebarUserProfile = sidebarUserProfile;
      this.saveToStorage();
    },
    changePreloader(preloader: string) {
      this.preloader = preloader;
      this.saveToStorage();
    },
    changeVisibility(visibility: string) {
      this.visibility = visibility;
      this.saveToStorage();
    },
    changeThemes(layoutTheme: string) {
      this.layoutTheme = layoutTheme;
      this.saveToStorage();
    },
    changeThemesColor(themeColor: string) {
      this.themeColor = themeColor;
      this.saveToStorage();
    },
    toggleMarketplaceSidebar() {
      this.isMarketplaceSidebarOpen = !this.isMarketplaceSidebarOpen;
    },
    toggleMarketplaceCart() {
      this.isMarketplaceCartOpen = !this.isMarketplaceCartOpen;
    },
    toggleMarketplaceUser() {
      this.isMarketplaceUserOpen = !this.isMarketplaceUserOpen;
    }
  }
});
