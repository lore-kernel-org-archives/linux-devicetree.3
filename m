Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018314;
	b=LkNNZtHskWVaYD54/oalNYOdMyB9iXnqr2lYmIn0+B3imlFDkLAI7rp7SDuOvWZnnmYz
	 WXF7DNn7nbn2EwtApsvS+KyOLCCsmuz/pYSfzJYMJ2X/eJVAA1lZrButU8ZDqRrf8CvX8
	 BXIVMn2VMduTf6JQOGRg8TO9TaQJnQ9JQFetVh0KQxlRKkfYGMYFt+R4JblYtzMZIgRP3
	 Kj1m4aGFViiBoj/kv7qZjKNH/33gPipqiTwpYYkJYJCBE9XX+vPs9jHfm15C+IDRfHlPq
	 ioCHGtsmbnj61JowREwlmdaSIkMop97t+A5XAhdVAf+AvpVxXdjO7Ol7Eb4kOZJc0zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Encoding:Message-ID:Date:MIME-Version:User-Agent:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding;
	bh=/GWLD72UHjKMXhxMxK16sWbAJq9Uoh9HSC433yriO8k=;
	b=y3AkPzJ5UuEfOeu/xpIGnfY9TwMJ92+XfrhaubISPhtlHwueVkUWrj8h6m5aA0uyEc/C
	 pqgXkhdsV49YYb7InfGA/dwGbJRDXYpyXw2APqTB74dbhRdLev5fR6kasSGpIU85rknrV
	 ByhiDHDzdV7ovd0Lrgh+K5OKilgmm86sBiACNOyUS1htD2rV67mRmo+wrAiDOrOOX7cVv
	 epoI/YrdDrntVJP7c+qZVQonmRL9XlG+ahA813gZDdPYE+oHUjVTTyo1MYOSGWSSwt/I1
	 9mb6bzmuQxn3hEUUu/MRcf+7xvXlo2GdyMtM8IamkS/Kaji80jRHnKrFlF5qbkosVQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzLWfoMJ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953E9606A69E
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953E9606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzLWfoMJ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so11993175e9.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018313; x=1798623113; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:references:in-reply-to
         :subject:cc:to:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/GWLD72UHjKMXhxMxK16sWbAJq9Uoh9HSC433yriO8k=;
        b=CzLWfoMJZA2IdJiYbuSTYyk6Z7dABV/dlg63U42877lJrgrJXL/CM9yq1vAMe392/v
         OR/e7D391Mf6qR4J6XIfudYY+Nq46djurxabzaKx8MIJ70qAJ1rHPr0qXAnmbdUi8o45
         onHFIxZNsi6BYHQ0R7nYwe3NZ1EiSb/8/S8hOQhT4BuEkQ3vfixq2MkW1eh+y6STlhW4
         Ptpp5Xd01GV90E2GsuILnRNzlPQq42UCvwWxW80nT5vws8CYMuj6YXibRcv4HK6/zlTI
         IrBcJHQXv3kRj3HTU06oMxplkJSfoPcYfKusON4wp99sLeCP3SIUpjmpmlJYbriNDFv8
         0IUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018313; x=1798623113;
        h=content-transfer-encoding:content-type:references:in-reply-to
         :subject:cc:to:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GWLD72UHjKMXhxMxK16sWbAJq9Uoh9HSC433yriO8k=;
        b=2hYAO2uH3G4MIOYrJjndtMkdFf4nAi7IceSffL8ykrFzezKPjDD1Y8xWNf9Vsmpa2m
         Od152WHjVCZJ1P4Fi5A7y/2iArty0YrUxVr0QdC1s9FGAvZejPSvTRr5nF3QOsbiIbjE
         FH7oEok1zU4//MusPfUweVy/Nv28Sv0CTfBIzgY5c1swSY1kuz9UNcmBMjcr3uPO7Xyo
         TQVSQOKbDLdtTXGeFbxtE5jwqZxIAD8e7ZPqiwgUJ7IwXndEbjN82ULis+Iz/xPUuJrT
         ZwwbwORU/9SdUIAhkz7kWfP9x8P3KWqQ4HgszwpeXssy3wZ0oVm+bRdfDepwWwol10IM
         64IQ==
X-Forwarded-Encrypted: i=1; AL+hErHwyEChFLFe8m8H8K7fyaz9cWJSWbMca8naHQxF68pA6JPwyYH1f2MqQ7TXXssRspzd4MdUT7kWOaUn@vger.kernel.org
X-Gm-Message-State: AB4q+uFdeo3rFO4qbgBD1HZLtx6xWhr7UkSc5mZtGPiNQBCxGQx+61I3
	hny34cfUFPjd6QCP/WhdybLOZY+/avdcmwIPecJ0T8WgRQ2JOnM+NmVc
X-Gm-Gg: AZFdTZf3Q2DDEwMBitFDW1cy8ehhrigvbppRfwXIfdEOfD08+lxJeu/+3jxZc47GT62
	60IEhFj7WlYqu97hK2yva42IjRbEmheJVouvnV7wgj8GUUoD4I7YaLHLsd1vHcqQSsJz+NKDUmb
	m3560gHnR2djFPEJccsLTI4ZIRFC7Jv8o3eNaTSzuA1wsXrCNn2Gh6LRCyy8AeICg5JN1MtD4S5
	6EkyJuiR3rxyWcqA13kWkKmjdhpPMizAsZ5nq+HZTC4p7JPIQ9qoe4m5sKvVYtME8Ls5PiIqYbB
	fH1LqDU7lwZ5j9tBhICRvZ0NMMLAVWKI+wINKn/0QWrTuAHV0+DSCVwcD9zDQOTpO7h2agKxd6U
	zHBbTi/J+CI9PjBalriDpGuBioLeqJSR23gSZnw9mRGu5YXg7l8Ca5mOPE7+IeUOWMTD5Ijc6xM
	Ma3bMpuqYWm3RvpsSjNRLos9oUp1/yGsm0bxgDkuLIOCYc3Fc2rFNdyBo6Pd7bTRK26gHZaaRIh
	xopEhcVOOgc5w0HAS3Z6HQlufvUo9ouoLixC7Gjq4Nh2VSs5c9JgKOJOKPFyKYZ9bHv4UF3g7Zv
	nWD/e65D1BC8gZbCJxUVrdjXO6sTpPCyS1cUDdInbSd6ij0qu1BmRWkOsPNiQHx7Y96wYrDnRKb
	9NgfP0ap9dE/W0Jlm2vS+U3lGvJwaGgi7AOgRhxqU1sgcqzXC56G5yoi7tQNwaQ1+mBMVe8uwTm
	RNtj0Efr3a9y7u3xaR7OQC3lDmwQkRVZDRqqXfd7+DqJY503rvG8ix5wBw4MfxMsfr1k98/dyky
	yzyAmat9h8UTASfT0Y=
X-Received: by 2002:a05:600c:a46:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bdcf8bff3bmr87305915e9.33.1798018312977;
        Wed, 23 Dec 2026 01:31:52 -0800 (PST)
Received: from ?IPV6:2a0c:5a82:c806:b800:c90e:9aeb:21de:585b? ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm349330115e9.5.2026.12.23.01.31.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:31:52 -0800 (PST)
X-Encoding: 8bit
Message-ID: <179801817593.382350.12904699340527986988@gmail.com>
Date: Wed, 23 Dec 2026 10:29:35 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk
In-Reply-To: <179801817593.382350.17491054554636592651@gmail.com>
References: <179801817593.382350.17491054554636592651@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OnePlus/OPLUS SM8550 charger firmware requires the AP to set vendor USB
properties 17 (OTG AP enable) and 24 (VBUS regulator enable) before OTG
host mode works. Add a quirk selected by the board-specific
"oneplus,salami-pmic-glink" compatible.

Send the AP enable during service setup while holding the driver lock, so
the VBUS worker cannot run before that prerequisite. The worker reads the
requested VBUS state and rechecks service_up and the setup-done flag under
the lock. Only a notification received during the current service session
is replayed, the cached request is cleared when the service goes down, and
both properties are disabled on unbind. Non-OPLUS firmware keeps the
original unknown-notification path.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 120 +++++++++++++++++++++++++++-
 1 file changed, 116 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 9015e73..435d509 100644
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
@@ -336,6 +347,13 @@ struct qcom_battmgr {
 
 	struct work_struct enable_work;
 
+	/* OPLUS OTG VBUS state requested by the charger firmware (NOTIF_OTG_*). */
+	struct work_struct otg_work;
+	bool otg_enable;
+	bool otg_pending;
+	bool oplus_otg;
+	bool oplus_otg_ready;
+
 	/*
 	 * @lock is used to prevent concurrent power supply requests to the
 	 * firmware, as it then stops responding.
@@ -1333,6 +1351,18 @@ static void qcom_battmgr_notification(struct qcom_battmgr *battmgr,
 	case NOTIF_WLS_PROPERTY:
 		power_supply_changed(battmgr->wls_psy);
 		break;
+	case NOTIF_OTG_ENABLE:
+	case NOTIF_OTG_DISABLE:
+		if (!battmgr->oplus_otg) {
+			dev_err(battmgr->dev, "unknown notification: %#x\n",
+				notification);
+			break;
+		}
+		WRITE_ONCE(battmgr->otg_enable,
+			   notification == NOTIF_OTG_ENABLE);
+		WRITE_ONCE(battmgr->otg_pending, true);
+		schedule_work(&battmgr->otg_work);
+		break;
 	default:
 		dev_err(battmgr->dev, "unknown notification: %#x\n", notification);
 		break;
@@ -1739,6 +1769,28 @@ static void qcom_battmgr_callback(const void *data, size_t len, void *priv)
 		qcom_battmgr_sm8350_callback(battmgr, data, len);
 }
 
+static void qcom_battmgr_otg_worker(struct work_struct *work)
+{
+	struct qcom_battmgr *battmgr = container_of(work, struct qcom_battmgr, otg_work);
+	bool enable;
+	int ret;
+
+	mutex_lock(&battmgr->lock);
+	if (!READ_ONCE(battmgr->service_up) ||
+	    !READ_ONCE(battmgr->oplus_otg_ready))
+		goto out;
+
+	enable = READ_ONCE(battmgr->otg_enable);
+	ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+					    USB_OTG_VBUS_REGULATOR_ENABLE,
+					    enable ? 1 : 0);
+	if (ret)
+		dev_warn(battmgr->dev, "failed to %s OTG VBUS: %d\n",
+			 enable ? "enable" : "disable", ret);
+out:
+	mutex_unlock(&battmgr->lock);
+}
+
 static void qcom_battmgr_enable_worker(struct work_struct *work)
 {
 	struct qcom_battmgr *battmgr = container_of(work, struct qcom_battmgr, enable_work);
@@ -1750,19 +1802,69 @@ static void qcom_battmgr_enable_worker(struct work_struct *work)
 	int ret;
 
 	mutex_lock(&battmgr->lock);
+	if (!READ_ONCE(battmgr->service_up))
+		goto out;
+
 	ret = qcom_battmgr_request(battmgr, &req, sizeof(req));
-	mutex_unlock(&battmgr->lock);
-	if (ret)
+	if (ret) {
 		dev_err(battmgr->dev, "failed to request power notifications\n");
+		goto out;
+	}
+
+	if (battmgr->oplus_otg) {
+		/*
+		 * OPLUS firmware requires the AP-side OTG enable property before
+		 * it reports an attached OTG adapter through UCSI. Keep @lock
+		 * held so otg_work cannot run before that prerequisite is sent.
+		 */
+		ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+						    USB_OTG_AP_ENABLE, 1);
+		if (ret) {
+			dev_warn(battmgr->dev, "failed to enable OTG AP: %d\n", ret);
+			goto out;
+		}
+
+		WRITE_ONCE(battmgr->oplus_otg_ready, true);
+
+		/*
+		 * A NOTIF_OTG_ENABLE/DISABLE notification may have arrived before
+		 * the service was up; replay the last requested VBUS state once.
+		 */
+		if (READ_ONCE(battmgr->otg_pending)) {
+			ret = qcom_battmgr_request_property(battmgr,
+							    BATTMGR_USB_PROPERTY_SET,
+							    USB_OTG_VBUS_REGULATOR_ENABLE,
+							    READ_ONCE(battmgr->otg_enable) ? 1 : 0);
+			if (ret)
+				dev_warn(battmgr->dev, "failed to replay OTG VBUS: %d\n",
+					 ret);
+			else
+				WRITE_ONCE(battmgr->otg_pending, false);
+		}
+	}
+out:
+	mutex_unlock(&battmgr->lock);
 }
 
 static void qcom_battmgr_release_client(void *data)
 {
 	struct qcom_battmgr *battmgr = data;
+	int ret;
 
 	disable_work_sync(&battmgr->enable_work);
+	disable_work_sync(&battmgr->otg_work);
 
 	mutex_lock(&battmgr->lock);
+	if (battmgr->oplus_otg && READ_ONCE(battmgr->service_up)) {
+		ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+						    USB_OTG_VBUS_REGULATOR_ENABLE, 0);
+		if (ret)
+			dev_warn(battmgr->dev, "failed to disable OTG VBUS: %d\n", ret);
+		ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+						    USB_OTG_AP_ENABLE, 0);
+		if (ret)
+			dev_warn(battmgr->dev, "failed to disable OTG AP: %d\n", ret);
+	}
 	battmgr->client_gone = true;
 	mutex_unlock(&battmgr->lock);
 }
@@ -1772,10 +1874,13 @@ static void qcom_battmgr_pdr_notify(void *priv, int state)
 	struct qcom_battmgr *battmgr = priv;
 
 	if (state == SERVREG_SERVICE_STATE_UP) {
-		battmgr->service_up = true;
+		WRITE_ONCE(battmgr->service_up, true);
 		schedule_work(&battmgr->enable_work);
 	} else {
-		battmgr->service_up = false;
+		WRITE_ONCE(battmgr->service_up, false);
+		WRITE_ONCE(battmgr->oplus_otg_ready, false);
+		WRITE_ONCE(battmgr->otg_pending, false);
+		WRITE_ONCE(battmgr->otg_enable, false);
 	}
 }
 
@@ -1809,6 +1914,12 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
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
@@ -1819,6 +1930,7 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 	psy_cfg_supply.num_supplicants = 1;
 
 	INIT_WORK(&battmgr->enable_work, qcom_battmgr_enable_worker);
+	INIT_WORK(&battmgr->otg_work, qcom_battmgr_otg_worker);
 	mutex_init(&battmgr->lock);
 	init_completion(&battmgr->ack);
 
-- 
2.56.1


