"""Pré-condição: APK da EBAC conectado à loja de teste, tela principal aberta."""
import os
import pytest
from appium import webdriver
from appium.options.android import UiAutomator2Options
from appium.webdriver.common.appiumby import AppiumBy
from selenium.webdriver.support.ui import WebDriverWait

class Catalogo:
    def __init__(self, driver):
        self.driver = driver

    def elemento(self, expr):
        return WebDriverWait(self.driver, 25).until(
            lambda d: d.find_element(AppiumBy.ANDROID_UIAUTOMATOR, 'new UiSelector().' + expr))

    def buscar(self, termo):
        self.elemento('textMatches("Produtos|Products")').click()
        self.elemento('descriptionMatches("(?i).*(pesquisar|buscar|search).*")').click()
        self.elemento('resourceIdMatches(".*:id/search_src_text")').send_keys(termo)
        self.driver.press_keycode(66)

@pytest.fixture
def tela(request):
    options = UiAutomator2Options().load_capabilities({
        'platformName':'Android','appium:automationName':'UiAutomator2',
        'appium:noReset':True,'appium:deviceName':'Android'})
    driver = webdriver.Remote('http://127.0.0.1:4723',options=options)
    try:
        driver.activate_app(os.getenv('APP_ID','com.woocommerce.android'))
        yield Catalogo(driver)
    finally:
        driver.save_screenshot('evidencias/'+request.node.name+'.png')
        driver.back()
        driver.quit()

def test_C44_encontrado(tela):
    tela.buscar('Ingrid')
    assert tela.elemento('text("Ingrid Running Jacket")').is_displayed()

def test_C45_ausente(tela):
    tela.buscar('zzqetcc908781')
    assert tela.elemento('textMatches("(?i).*(nenhum produto|no products).*")').is_displayed()
