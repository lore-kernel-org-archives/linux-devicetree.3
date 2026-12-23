Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013818;
	b=IT/9BybYq0j76mDo7BWkzcQKkisEDTlh36fYodQhiyr0DKz09el/+VBNzianm26Entxl
	 XCin7gBWxEbkagyf3jtr/oB9L5dljMNBwArKnCmjodN8JfEfZyeAOMt9JCpjyAxn4D3Gp
	 d/CFtmDB+co8ZufbtVUYTi+fe9V/78xC4tv25ZrFbE7GQ2QxP7vqeRRL6jphF5Xy04DXF
	 z3cptuoxH92PiDww2jhtxh4xEctX6A51eq4ZyclTkcYmtbowxgDqanpErIhcsfMgT0/DF
	 4NbM7wkuyXujj4/0Bv4bfrWGVmems2Kjk6KbRXHZoSuE+kOn6RxLZtRMLiDx5Jj2Jsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/6jnhsax9c0TlRbeKg+ZFG56Zj+8uUFuyNqfzqibS5E=;
	b=jOsFbfYSgou78p37cJSbftEhRFDbJp9C34awPWpvAR/yCRQfopYMn9qfbgpStYwgmm9u
	 cCf4Ift+wByf+/yS0yv0zi+ljcdUoU2kDXq7QH63Z6cxXayN+AQeRlkuJZiRHHlSo3jMj
	 Wi+zYOCXt4Y8mDBe8F4VynT4mmDdXPyvFt2P9WLZ3OQBB9PRta7jOhw9pRAHxas+fn5rx
	 QVhckuIM/+kN/9Z+UnxgQ61sCEwg/45hkjmJMemUsu0GkHFs4lzQUXL4fOBMJuVWJLSiY
	 rkRxYYhwsgOYtRN1Kzb2CRwfLRxpSV40mQ+eXHh1bt7IZNudidLPiOtUQ+DYJuqqIAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtMU0uBo;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B930606A33B
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B930606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtMU0uBo
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1078718f8f.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013817; x=1798618617; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/6jnhsax9c0TlRbeKg+ZFG56Zj+8uUFuyNqfzqibS5E=;
        b=PtMU0uBominJjwoTyOaOCq33mAE6+iDvYFQVdIl/plze1in7S9lOXgK55etYo3QJIo
         BoRzKIY2yrc/EOYyXgKvXsIR0rDSaqi4ZG/GLLX94EwDnmKBwhQoOA8rPlLNHhxrYMVT
         lkiZHpDDO4AV7XCfkg8JB8zSX48gy+TphTcdiC9dtHvijXbtFG2MWTIPYF7h7caHZbUf
         824Fp5Oua2zT+9G9qhv1x3ZDwpkDywZwpgOGoLAUB7uBc4d1IL+L6RPD+yr+sR8gX8gn
         gWPVN646z5pYqpIltfsz+Etd2PTgQi0aPU0Z3LX1QDi0dTeWIvC/xjkufGtZfkGtrtHr
         IzLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013817; x=1798618617;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6jnhsax9c0TlRbeKg+ZFG56Zj+8uUFuyNqfzqibS5E=;
        b=Ao0mo6HFYGRSXShTGxuecQQklClNZqRRSuRPCj6U+eLuU/NG5U03/Uacj6Tm75Hk+9
         IqYIieSfwLmyVpozcDdKuw8tWK4DEBp40lpXsPyoC43odTShNstfzCkR+7X6iI/NhXDV
         tW0344T3Qprq1Y7rGuNC03bWJO0Oh+McdTmQbVL6nrO4rzMCIyUxOJMZe6k4fX+2/QiY
         kq9kt5z91DP5Htkq2eOyzmHj8KKTHZ2EkeCYom8/uDyINTLkAhxTYomi6MUB99tR0dE4
         iAa0kJSFKsDvxCNY0L/wy+emF8XJQ9PgBl6z9aPKhX0+mLzjEY56HLgbmYKKNUY6oxcX
         bruw==
X-Forwarded-Encrypted: i=1; AL+hErEl0j5bT2qvcKGCf3Zxa1uPjxh+LeBdyIZPASxqze6hTQGysi7x458qr0N1dYsC6d78hpRLidIAeFQ/@vger.kernel.org
X-Gm-Message-State: AB4q+uGnxV9aNOdcVovY3y+BcjzmUd7pigaBzI5F6U+9Ulmn2aM7TSdd
	ppHcRHR7xkTWDfsS/zHYHuxNjWNeF6jac/9qokwTY7h8RXHp2Bvy5s5t
X-Gm-Gg: AZFdTZctyRaMx4Bnoywk8bimnKAdxJkAzDH6mN9Fzu1MjMNpsDuYHzZB996IvLCUQQT
	xQ1QPATShAPWvB8ItZxacDV8TXczRZBMnvm+PkV+CVa85M3xbF4v1I4+pvIFFDml/+G7HdZ9hvB
	iFlBfwLcqQoZRb7QuNkn9y8/OrcZolRPDO+UXb+eMxn+qZ1gb85/XNUKzl+Vb/rrTYCvlDK5y2x
	pX2iVWvge7c2/rUtQV7poYJP9dKUAPumC4b+hnkJM3RKlx+rkZhz+4VWqpESpaOvPEfoYbMHNob
	FqpEiAx3AbRcvngYJWz+TD9Lk3GFl6fa7HbPtquXOS8vf4foj0PIwiWlUencsCl7HpXh+zMoHdG
	rP9pGbcizu9m3KreNcIWgCKzm5F/GaU+3RpYQ5i9GXTpjPxbcs1+dTeDsVOkTDPRLUjirXm4ie9
	Gd5MsXWVRq3n4at1le7yJtYYblYWE/zryhTs2pkVdAhyeG/Az+E3fH/ZKLoBlt06wpczETo8EU5
	pP7Tlen9nBSVl/w89RSaOZUDC2Pg6LjWyGrAIpy2MD1sIxOGWcgph8jVc2dmkvEb5HNfv9tqTef
	ct12q9AzKJfsCEyjhtu3Ncka+Xbyet/IK7EMdtPXublj2FxhCcXUNK7X9uBYcoFTZmFitaIzWSY
	wN/rvE6U5H94FgUOU49TStOhGp/X/CZQrusXEmsODwUKuBOkYLNPZUuFXva8lrQ2yy0m327YXlw
	ShWAv9OMsaVkD0V53FTTSJli0DgjAo3zzgZn7I0AkwW7Z6
X-Received: by 2002:a05:6000:2311:b0:4f1:384d:e03c with SMTP id ffacd0b85a97d-4f1384de2a7mr6934139f8f.18.1798013816779;
        Wed, 23 Dec 2026 00:16:56 -0800 (PST)
Received: from [127.0.1.1] ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm31498746f8f.53.2026.12.23.00.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:56 -0800 (PST)
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk
Date: Wed, 23 Dec 2026 09:16:52 +0100
In-Reply-To: <179801381206.356402.17576132083309258900@gmail.com>
References: <179801381206.356402.17576132083309258900@gmail.com>
Message-ID: <179801381207.356402.12700758006454351619@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

OnePlus/OPLUS SM8550 charger firmware requires the AP to set vendor USB
properties 17 (OTG AP enable) and 24 (VBUS regulator enable) before OTG
host mode works. Add a quirk selected by the board-specific
"oneplus,salami-pmic-glink" compatible that sends property 17 when the
service comes up, tracks BC_OTG_ENABLE/DISABLE notifications and replays
the last requested VBUS state after service_up, so an early notification
is not lost. Use READ_ONCE/WRITE_ONCE for the shared state.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 80 ++++++++++++++++++++++++++++-
 1 file changed, 78 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 9015e73..19092f8 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -89,6 +89,17 @@ enum qcom_battmgr_variant {
 #define USB_MOISTURE_DET_STS		9
 #define USB_TEMP			10
 
+/*
+ * OnePlus/OPLUS SM8550 charger firmware expects these vendor USB properties
+ * before OTG host mode (VBUS output) can work.
+ */
+#define USB_OTG_AP_ENABLE		17
+#define USB_OTG_VBUS_REGULATOR_ENABLE	24
+
+/* OPLUS charger notifications (values from oplus_battery_sm8550.h). */
+#define NOTIF_OTG_ENABLE		0x50
+#define NOTIF_OTG_DISABLE		0x51
+
 #define BATTMGR_WLS_PROPERTY_GET	0x34
 #define BATTMGR_WLS_PROPERTY_SET	0x35
 #define WLS_ONLINE			0
@@ -336,6 +347,11 @@ struct qcom_battmgr {
 
 	struct work_struct enable_work;
 
+	/* OPLUS OTG VBUS state requested by the charger firmware (BC_OTG_*). */
+	struct work_struct otg_work;
+	bool otg_enable;
+	bool oplus_otg;
+
 	/*
 	 * @lock is used to prevent concurrent power supply requests to the
 	 * firmware, as it then stops responding.
@@ -1333,6 +1349,14 @@ static void qcom_battmgr_notification(struct qcom_battmgr *battmgr,
 	case NOTIF_WLS_PROPERTY:
 		power_supply_changed(battmgr->wls_psy);
 		break;
+	case NOTIF_OTG_ENABLE:
+		WRITE_ONCE(battmgr->otg_enable, true);
+		schedule_work(&battmgr->otg_work);
+		break;
+	case NOTIF_OTG_DISABLE:
+		WRITE_ONCE(battmgr->otg_enable, false);
+		schedule_work(&battmgr->otg_work);
+		break;
 	default:
 		dev_err(battmgr->dev, "unknown notification: %#x\n", notification);
 		break;
@@ -1739,6 +1763,25 @@ static void qcom_battmgr_callback(const void *data, size_t len, void *priv)
 		qcom_battmgr_sm8350_callback(battmgr, data, len);
 }
 
+static void qcom_battmgr_otg_worker(struct work_struct *work)
+{
+	struct qcom_battmgr *battmgr = container_of(work, struct qcom_battmgr, otg_work);
+	bool enable = READ_ONCE(battmgr->otg_enable);
+	int ret;
+
+	if (!battmgr->oplus_otg || !READ_ONCE(battmgr->service_up))
+		return;
+
+	mutex_lock(&battmgr->lock);
+	ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+					    USB_OTG_VBUS_REGULATOR_ENABLE,
+					    enable ? 1 : 0);
+	mutex_unlock(&battmgr->lock);
+	if (ret)
+		dev_warn(battmgr->dev, "failed to %s OTG VBUS: %d\n",
+			 enable ? "enable" : "disable", ret);
+}
+
 static void qcom_battmgr_enable_worker(struct work_struct *work)
 {
 	struct qcom_battmgr *battmgr = container_of(work, struct qcom_battmgr, enable_work);
@@ -1754,6 +1797,31 @@ static void qcom_battmgr_enable_worker(struct work_struct *work)
 	mutex_unlock(&battmgr->lock);
 	if (ret)
 		dev_err(battmgr->dev, "failed to request power notifications\n");
+
+	if (battmgr->oplus_otg) {
+		/*
+		 * OPLUS firmware requires the AP-side OTG enable property before
+		 * it reports an attached OTG adapter through UCSI.
+		 */
+		mutex_lock(&battmgr->lock);
+		ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+						    USB_OTG_AP_ENABLE, 1);
+		mutex_unlock(&battmgr->lock);
+		if (ret)
+			dev_warn(battmgr->dev, "failed to enable OTG AP: %d\n", ret);
+
+		/*
+		 * A BC_OTG_ENABLE/DISABLE notification may have arrived before
+		 * the service was up; replay the last requested VBUS state.
+		 */
+		mutex_lock(&battmgr->lock);
+		ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+						    USB_OTG_VBUS_REGULATOR_ENABLE,
+						    READ_ONCE(battmgr->otg_enable) ? 1 : 0);
+		mutex_unlock(&battmgr->lock);
+		if (ret)
+			dev_warn(battmgr->dev, "failed to replay OTG VBUS: %d\n", ret);
+	}
 }
 
 static void qcom_battmgr_release_client(void *data)
@@ -1761,6 +1829,7 @@ static void qcom_battmgr_release_client(void *data)
 	struct qcom_battmgr *battmgr = data;
 
 	disable_work_sync(&battmgr->enable_work);
+	disable_work_sync(&battmgr->otg_work);
 
 	mutex_lock(&battmgr->lock);
 	battmgr->client_gone = true;
@@ -1772,10 +1841,10 @@ static void qcom_battmgr_pdr_notify(void *priv, int state)
 	struct qcom_battmgr *battmgr = priv;
 
 	if (state == SERVREG_SERVICE_STATE_UP) {
-		battmgr->service_up = true;
+		WRITE_ONCE(battmgr->service_up, true);
 		schedule_work(&battmgr->enable_work);
 	} else {
-		battmgr->service_up = false;
+		WRITE_ONCE(battmgr->service_up, false);
 	}
 }
 
@@ -1809,6 +1878,12 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 		return -ENOMEM;
 
 	battmgr->dev = dev;
+	/*
+	 * OPLUS quirk (board-specific compatible): the charger firmware requires
+	 * USB properties 17/24 for OTG host mode to work.
+	 */
+	battmgr->oplus_otg = device_is_compatible(dev->parent,
+						  "oneplus,salami-pmic-glink");
 
 	psy_cfg.drv_data = battmgr;
 	psy_cfg.fwnode = dev_fwnode(&adev->dev);
@@ -1819,6 +1894,7 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 	psy_cfg_supply.num_supplicants = 1;
 
 	INIT_WORK(&battmgr->enable_work, qcom_battmgr_enable_worker);
+	INIT_WORK(&battmgr->otg_work, qcom_battmgr_otg_worker);
 	mutex_init(&battmgr->lock);
 	init_completion(&battmgr->ack);
 
-- 
2.56.1
