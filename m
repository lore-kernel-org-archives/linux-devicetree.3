Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012768;
	b=Pde4mlYhe04ZhWDdRR5hcDV5EKC/hvydUmmHWPUrzzcIdeSc8sUJaULPAq/0d9ANjxyi
	 GLE0lF73CnkI0zsUZYpEZKrclJDXjz10xzUXL+wN0z8wdgQGgehWJuqEwQ1pmJXxkKuuc
	 tuT65jBlgWNmJ8vPXMFH+y/41VJ3fAx/FmdbVFGVWQvJ6oVvcDpCKLBxjXoNz0dYT+U1k
	 1wSaOcxVagqzbgozH5BuifBixxx+fpHFyF3cJIaKQ/2SOyHA/Zvqcg4Eth/CxtHEg+vQ7
	 w72Oa6sxOAutgB0nt1dnvGK3VT74qQuVruNwlX9/cCypZRYayt7brzyStUzWsyDYMNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
	b=btpvjbZO5pgCONG+EiryCURk8jebXSz5reaXCsmcR07/Nx68ZKaGVkXnVgFoPzeIvbdP
	 1Bxj7uvqQeJd7u1n3SpoFucroVpKA1OF5Cx+uPm4T9L+vM3HumugjGW0y+uO5cl0OGm9C
	 hSTbC8hSKv4oj9AP8qiK/WCKgHtWizf/Q2/bDwajQHU3MhE0/nQsW6Yei4oibw73M7Asz
	 1qdB4qGTcxBEfu2mTXYdSCkkHGmh453fxn8CGwix/H5G0X49NEpsX4a1Z2rR5VhLpLMWH
	 0g/3wsYrziTEidDZD4arEfC7RGYojAgChV3K1HLG+tpSeLYPHAmU8UfKc33UfYirOgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuPv2HrK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A25606A684
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A25606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuPv2HrK
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1903393a12.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 23:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012766; cv=none;
        d=google.com; s=arc-20260327;
        b=JhU2gHdizQeGwHdk4Pc0A+zufu16wDT0KlmfYoQu9VZkCDDms9/0Nd1EBipNPIMkiN
         FjbWxi+RtwH57I8jv/LPcULN+AC2/wes2/JQ/8COIJ+xp80WvmUJFxXwNRuqWA1yZeFq
         xZStG3CWCmLBy3cjy2f6FtqmZLzkrVb6wfvUKRIqC6bg3ylWzsIor7pV5LWjqGMpVSRh
         09L+RgQ1ulIX8B/wvRieqwGgCdDzaOW60aBXaZ65uImo6YG2gYsblISpP750og10Ly1t
         6bp3SH45A4hRk96UltioPmsfrANt3cMenuWwiB70W0h6qkR683HF7FCEqMAuxcbuGXXs
         lr/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        fh=4swlXdveVkqt+2fU+1WCgAx6kC0HIL9csjAw8RCc4dI=;
        b=iq+SyHjVAzdVItHeDmGV5HqweTzdaECX8u8fylpg7fAzI7vXetlbvnL759fE7P4V91
         ra/LmmXMqsR6/OtkBNq87r9qzaZf3ME/pUGJeHGxpn5RzD6qPbPPQaEt/4RqKydn0092
         PL3GiFSX9XvAEP+9n9udY5NFOYH7DvJpfQnfT8biQDRbS+0tUL7MdUjprH/vWBwJfFZc
         XdHaPJ0fb3ZtzDYJ3IX2fxeUqTiWUDQk6KCdIF/xeEM8ljHGpZ3Ia7lh04F9tHo5+P4I
         y7GGBnKAVqJxuf/NenDJjk9PJCljRMK4MHUOdBvhaE/FyY/TspQwVMcsUUDApPSKuydC
         dtLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012766; x=1798617566; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        b=AuPv2HrKVe1ecZCJO2ebcm/rdOqZ70rVLnbN52HAIQsu5Aw7Q6GncbGCS6ZzD2MfpN
         3MFS5/uqB0SMoiznMmLjuYcn7QoxXBpYo1DzUrM76zIzzI5M64PHWmyqtnMUTdyYz9jw
         mza5MucYRZS0a5cF5Tl+8XOR5Vig4od7O4qyOA10fM4E/7CXiYds3AOwyaHL8+YwHCzD
         +kDiDGIO3vVYfOon8ZMg5wkM1BVxweiFUv+qWGz1CuN+flVvoJ2e/cb09b+S2neghB/u
         lgUsJ48rnNnPuskRPvuDitNSz4EDYwm15MfwBE3XK3yx6nQ5AeODRRy2LTU0Yjm95gXZ
         ZX5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012766; x=1798617566;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        b=yDP6jEjajrSkz4tQrPP/8zo6kCfc/uHwXQUBUmoEJ6ks0WkRqlykk+8+8dY7RPtUV/
         +EMvBw6nCstqmiD6jrLMm9MYiGO+DFYNleSJeA52X2FvnpgsgeKvnUziT70C9oWF2aux
         sSklB7xKaKsq6MyQ2086+CzmtslW0/SYzh9V0kXY7DX095OhpGNgvcFuPD5rMKSH96xD
         jlvQXulCkQvFMb+FtYmCB+jQWjgNs/S7uiZXKdP6/y640kZcRd79/XdiH4PQqxLVftBW
         HcsR0C2FGsW8yEPAjM8PQBi28p0MSSEwV67StlCy+FWWEE18uc9FTRJgmzxiGB0dgeTL
         SR3g==
X-Forwarded-Encrypted: i=1; AL+hErGF52iWJLiIuNw64kLAKXIG9XnVCHfLIa8gCC9bxFqg9dkpZQ+zYQiHWdXNyK4Wnv6EURA5+3EnNkQ9@vger.kernel.org
X-Gm-Message-State: AB4q+uFrmzXClL8dZvrYvU7BKRKnLpZ6RW8ghqUb91ZikXcrQkZ+QLMW
	a9sjeJ7tRg4ajr6fB9MrXWBAvLAo0JnBwKNgUEYn+Ybsypf8XFgnwApbg/bbur5rB4r/KQcXCup
	XEOGobZeKucxEcD2p0jEt6WdZmp21Cas=
X-Gm-Gg: AZFdTZdfcobPjM/12207p8feEENVOCpxrO2+LGZSuwIy/rNRYj17hY/w5KdN0/5RdIh
	IisDvg44Molnzz9KQrltXk3HewzC5m4dSu+8H+OFzJv/ZLfBoUNQeMrSMZQTMqPcwTAy6o4Bwhh
	0VW/EcbTLjMgnf2Zhy3Yw6FeHIN8AoaxJ7Y4V2LnemMRWhJ5T3LXNSA8gDFZhV+CkbKS8XqGKCf
	oe4Nk/4NHU0Z2LCME6GqEs7X3R1IJ4Qj/elV4K74ktqKqT6iP14NYyQ+MG6dpFuz7FlpyED1buC
	KrhG71nlFZYj2PlDmTCJ+K/5hVWbiRHXybtNZ2qlcm2SNBvBG71vAGEFnJFqFsuIokfCTXVCtMf
	AQkdU+KBhwrCeotXB61CbGSgLYLVyGkDfU+azph17Io5a2uFInsf54M63zL6PJ9EFlfHSzF2b3j
	3hA8lmmkQ38DWtoOUSZATHAspXa7XH5HfuB3PmilmqDgNMJalYLsEWt0vNiG+TQO49DSQdFRbHh
	lAmPPEhzbYIh6z9r3jLUdeCt3lje0E/mab1k2q1QBF2jBeplvWlvrdHiJQM9EL3eXLWc6GdpgdM
	2kYq7NZ9XqlU4e4Zq+blMBmN1nQ=
X-Received: by 2002:a05:6402:254d:b0:6d4:6572:501 with SMTP id
 4fb4d7f45d1cf-6d465814b84mr870136a12.39.1798012765768; Tue, 22 Dec 2026
 23:59:25 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:59:25 +0900
From: Coldboot48 <fpestudios48@gmail.com>
In-Reply-To: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
References: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:59:25 +0900
X-Gm-Features: Aa3M54q6HZp1T2NTw_iV0Y3DoH0Cwu-8PSO2wSqIu39dNkwRWM0ZezV3NW5ZwJU
Message-ID: <CAKtGcbkZoZP6sDfHC0ehctmyQjCBgpDBCB_0_K18O+B=dVHRDQ@mail.gmail.com>
Subject: [PATCH v3 2/2] power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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

diff --git a/drivers/power/supply/qcom_battmgr.c
b/drivers/power/supply/qcom_battmgr.c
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
@@ -1333,6 +1349,14 @@ static void qcom_battmgr_notification(struct
qcom_battmgr *battmgr,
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
@@ -1739,6 +1763,25 @@ static void qcom_battmgr_callback(const void
*data, size_t len, void *priv)
 		qcom_battmgr_sm8350_callback(battmgr, data, len);
 }

+static void qcom_battmgr_otg_worker(struct work_struct *work)
+{
+	struct qcom_battmgr *battmgr = container_of(work, struct
qcom_battmgr, otg_work);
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
 	struct qcom_battmgr *battmgr = container_of(work, struct
qcom_battmgr, enable_work);
@@ -1754,6 +1797,31 @@ static void qcom_battmgr_enable_worker(struct
work_struct *work)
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
@@ -1772,10 +1841,10 @@ static void qcom_battmgr_pdr_notify(void
*priv, int state)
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

@@ -1809,6 +1878,12 @@ static int qcom_battmgr_probe(struct
auxiliary_device *adev,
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
@@ -1819,6 +1894,7 @@ static int qcom_battmgr_probe(struct
auxiliary_device *adev,
 	psy_cfg_supply.num_supplicants = 1;

 	INIT_WORK(&battmgr->enable_work, qcom_battmgr_enable_worker);
+	INIT_WORK(&battmgr->otg_work, qcom_battmgr_otg_worker);
 	mutex_init(&battmgr->lock);
 	init_completion(&battmgr->ack);

-- 
2.56.1
