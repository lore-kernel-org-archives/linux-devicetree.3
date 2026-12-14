Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259292;
	b=E4MzBpb2VB1ssEIuameVFu3zF38FvXLxxQBnqRFqnmqGLhlB13qx3EXnXJ6GTBhPuRea
	 Nhm5nqQ5jXuzK+rPtcCQ2G8t+ZaWO4WdytDdtTk3GfhlhNpmFdz/kTIccNbZTAl1gXRVn
	 VEdA1YmZTbZNajiHd0cMMAwvMqa97nayGFZWToZFY5R8dMZ2lJDc0J1IB6rWdp1kNGye3
	 d3J8LaATkWGawgNZvGUBDdU4H+7+VUcnVLbq0ktQtFvju8j3Mr4Tpd7cuINIzoKjVlSk/
	 6nG4mZcP4MLfyLUZWz6d9Wm+QFA5uNFqmfa5MUGFZ2NGFHdcmE/CsFyTAoF/OqMMltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bFh8x0O48sbDY6XTcweZVHxXEFndulkFQ/8gowOUg5I=;
	b=BytgKidQj3ewqKFFbExtrBQMq/LSC+dWwtYautYAs6xheJKdLTbtNP5kXQYz4I1/PO3x
	 gP1gWM91xI2ocznp/+Up2zdvYH+dxuLfcpnjPrxQLvY9Z4OjWlWljeGjVTP79sonwXII/
	 hJHjq31COd6k6Uff6+XWC5ee4+EDYr64j9Kxjm9d3ucG+O/c8gEur1+eS+KUl35DNXh+U
	 hPBi+37h8Euu3U6+/pqFgacniAcow4QLdxd7Q0RXzT5VMTcvC7cD0ZPOx6RkequkjeU+w
	 PtSzjqntix9RIh+0hMZSaRfqPHNuLMxsO8h9ycOieXnhqWdYgcLMBsf98+IobAE1omQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="E0/3mBGK";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64212606A32F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64212606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E0/3mBGK
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so2121666f8f.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259290; x=1797864090; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bFh8x0O48sbDY6XTcweZVHxXEFndulkFQ/8gowOUg5I=;
        b=E0/3mBGKmF3T/8JqW7xtD28S7RQqIG+hVlzkE7cEc3fYLE1DxXKZgw7qVozqZ1ylS3
         j38mOwE6Il80ufh8GhXpGgC8loobsaNXQ2/auc1soElT/GP+4zHTTGhkA+4vlJNZSBiq
         +lRHcMMy76Xx0hWETkWbL4ipqS8Garnh7/mN2upNYNFyM5MTGduB9nnkdI8SiyPq8pmo
         t3sEsmpmsaSpoatCIJrhTiQ+MhSjoCf7ChVMFxA9lN818PXbLwFyQVd2kk/v8pvxad3x
         ig25CroewkMPe4JXHKO9EVI1J2BeAwzmvx/JB+eOOsN2vLlhud4413VbxUmUrp1tcwC0
         bBGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259290; x=1797864090;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFh8x0O48sbDY6XTcweZVHxXEFndulkFQ/8gowOUg5I=;
        b=138m971M4Ol53+qeOxyDqyi7WcINJgwAVq+BkTptZG+tzbXjEW2aoqFkCge8wz7Hgf
         aEz2ywFVFQrMWAS1H3JvMD9VoNh8w13E6fZxVfhESKA0elmpkLG+jkIa/UXiGtKE+d5c
         uaCt82ZlI+E+pTqmZZKRsnYfm/tniPIjzCNrnInJBOukZKblBi6P8d4t75fgL5ddVc/v
         4HB7wo336C6YHKXpOH9cPO9yYI/5IYH0Fwa+HZRH2k97mlprsIfm6nzL8eWHm3An7y/M
         kep+G68Laed7DWJyWGrNKjXpEnPk9OGVyX77U0fD6BKa4zpbyySAme3d8807ej9oE39G
         nguw==
X-Forwarded-Encrypted: i=1; AL+hErG/g6IUTCIEh8Ma4zccWK287MVdVbn9wbEuOEb6c9v3p3VBgIIGMh4NjDHnfSCtRpsWoEVMYr8Creog@vger.kernel.org
X-Gm-Message-State: AB4q+uFLAUYemp/phVCrAnb3SUG1QV7LUTQfQLgwy51wL+Ih6oHWb25j
	W2STQs3J3y7hpfM7Y7BwtSUuQlCpN+29Jq6JTJRZEWsjw9MysnlZF9C8rBk+0tyO9sI=
X-Gm-Gg: AZFdTZf7xv3V2YrZQfCrseHz0FP5zHECn19SiFJuYT9CBd1zyuo4kKpB7OGwxukxaMe
	QXWgY5hkRFhV1GV3xvHpQmSLPw2UYlUOj+2m20UwoF+sHWQ4A2W9rfnIqtQoKWy0e2D+rP0VBcS
	606Z3IEy5Bo1gXpF3kmcHwHD9EQ+nzQ6y4ubIq1ecsAnhn1Z48vu7KVPJS6vhLiQnbaLqiu1Exi
	QMvjGdRbyh9ZQgQGb4S2oIWr04uDXKdvO0t6Ng037kvflzYhGaxA5gt2SnfFg46ZX+Al6asOVwu
	whWm/JPzzrWkT+igDk4YM981EFxa11x7kOTDLo35TngqXJxIdu6RD5XfUvZXZqCHUfSSopyIgS4
	8DDOAeLhvZSSkoXEBkQlQuRi0OsffY+Jx/3ghvYRe/AhsttqpZ1ps2iiWVNpRqlqbojE2iBYqbg
	8NH5QfpjLtUHjnlvDa4GE/qH6xNyUHsWdwptaMIFulzc81O3bIbNZxOvwzQ/xskgwfuTzL1nH5a
	1ICdPxQUxxWZneo3Z5IYCYnEEPyeu4iEM10sMsiA3+APmTXC995oiFZ2gr55U9gTbPunU2yF6kH
	NfhAqYPzg1/PNC7n6/0+iC/6i4+F7K3WnsOrLCXCF4Cb974JYM+xjtYQTf892llVjV/ZI3kHTOz
	LUhoOvE+PlAZQwSq27maT49l45P6tU4ZRD5xhcw==
X-Received: by 2002:a05:6000:2287:b0:4a6:8012:197 with SMTP id ffacd0b85a97d-4e55710033cmr11658471f8f.2.1797259289606;
        Mon, 14 Dec 2026 06:41:29 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:29 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:41:05 +0100
Subject: [PATCH 10/10] docs: hwmon: lm25066: Document the LM5066H1 and
 LM5066H2
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-lm5066h-support-v1-10-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=6335;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=WfDaxKq3eb2e/CKDKCuag7lpIjwLIqkBjl48aHH79ks=;
 b=U3GwMK37U/zJFxH0yYKInxkNWPcZiD0mtw37ChM4mSqv0mfilcoGePPgaoUvmTGdaOZAD/IKd
 fWfELv7KIuGCxVKJNaL2aFMyFxcKjaiixh1rUeVVXD4EzYC59HAXUXN
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

Add the two new chips to the list of supported devices, describe the
additional sysfs attributes they provide, and list the manufacturer
specific registers and commands which are reachable through debugfs.

Also document that the driver assumes the default state of the CL pin
when the current limit setting is not described in the device tree,
since that selects the telemetry coefficients.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 Documentation/hwmon/lm25066.rst | 103 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 101 insertions(+), 2 deletions(-)

diff --git a/Documentation/hwmon/lm25066.rst b/Documentation/hwmon/lm25066.rst
index a2098eb24090..31720ff1cf26 100644
--- a/Documentation/hwmon/lm25066.rst
+++ b/Documentation/hwmon/lm25066.rst
@@ -57,6 +57,16 @@ Supported chips:
 
     https://www.ti.com/product/LM5066I
 
+  * Texas Instruments LM5066H1, LM5066H2
+
+    Prefix: 'lm5066h1', 'lm5066h2'
+
+    Addresses scanned: -
+
+    Datasheet:
+
+	https://www.ti.com/lit/ds/symlink/lm5066h.pdf
+
 
 Author: Guenter Roeck <linux@roeck-us.net>
 
@@ -65,8 +75,11 @@ Description
 -----------
 
 This driver supports hardware monitoring for National Semiconductor / TI LM25056,
-LM25066, LM5064, and LM5066/LM5066I Power Management, Monitoring,
-Control, and Protection ICs.
+LM25066, LM5064, LM5066/LM5066I, and LM5066H1/LM5066H2 Power Management,
+Monitoring, Control, and Protection ICs.
+
+The LM5066H1 and LM5066H2 differ only in the number of gate drives and are
+identical from a PMBus point of view. Both are referred to as LM5066Hx below.
 
 The driver is a client driver to the core PMBus driver. Please see
 Documentation/hwmon/pmbus.rst for details on PMBus client drivers.
@@ -82,6 +95,15 @@ details.
 The shunt (sense) resistor value can be configured by a device tree property;
 see Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml for details.
 
+The current limit setting selects the conversion coefficients used for the
+current and power telemetry. It can be selected either by the CL pin or by the
+DEVICE_SETUP registers, and the state of the CL pin can not be read back. If
+the current limit is left to the CL pin, the driver assumes the default state
+of that pin, which is 25 mV on the LM25066 and 50 mV on the LM5064, LM5066,
+LM5066i and LM5066Hx. Boards which strap CL for the other setting have to
+describe it with the 'ti,current-range' property ('ti,current-limit-microvolt'
+on the LM5066Hx), otherwise the reported current and power values are wrong.
+
 Platform data support
 ---------------------
 
@@ -137,3 +159,80 @@ temp1_crit		Critical high temperature.
 temp1_max_alarm		Chip temperature high alarm.
 temp1_crit_alarm	Chip temperature critical high alarm.
 ======================= =======================================================
+
+The LM5066Hx supports the following additional attributes.
+
+======================= =======================================================
+in1_lowest		Historical minimum input voltage.
+in1_highest		Historical maximum input voltage.
+in1_reset_history	Write any value to reset the history.
+
+in2_average		Average measured voltage on VAUX pin.
+
+in3_lowest		Historical minimum output voltage.
+in3_reset_history	Write any value to reset the history.
+
+curr1_highest		Historical maximum input current.
+curr1_reset_history	Write any value to reset the history.
+
+curr2_label		"iout1"
+curr2_input		Measured output current.
+
+power2_label		"pout1"
+power2_input		Measured output power.
+
+temp1_average		Average measured temperature.
+temp1_highest		Historical maximum temperature.
+temp1_reset_history	Write any value to reset the history.
+======================= =======================================================
+
+The chip clears the minimum, maximum and average registers of all channels in
+a single operation, so writing to any of the reset_history attributes resets
+the history of every channel.
+
+
+Debugfs entries
+---------------
+
+For the LM5066Hx, the manufacturer specific status, configuration and action
+commands which have no hwmon equivalent are available below the debugfs
+directory of the device. Register values are read and written in hexadecimal,
+action commands execute on any value written to them, and block reads are
+dumped as space separated hexadecimal bytes.
+
+======================== =======================================================
+diagnostic_word          DIAGNOSTIC_WORD (E1h), read-only.
+status_mfr_2             STATUS_MFR_SPECIFIC_2 (F3h), read-only.
+
+adc_config_1             ADC_CONFIG_1 (EDh).
+adc_config_2             ADC_CONFIG_2 (EEh).
+alert_mask               ALERT_MASK (D8h).
+bb_config                BB_CONFIG (E4h).
+delay_config             DELAY_CONFIG (E7h).
+device_setup1            DEVICE_SETUP1 (CCh).
+device_setup2            DEVICE_SETUP2 (EFh).
+device_setup3            DEVICE_SETUP3 (F0h).
+device_setup4            DEVICE_SETUP4 (CDh).
+device_setup5            DEVICE_SETUP5 (CEh).
+gate_mask                GATE_MASK (D7h).
+iin_offset_calibration   IIN OFFSET CALIBRATION (F2h).
+oc_blanking_timers       OC_BLANKING_TIMERS (E5h).
+p2t_timer                P2t TIMER (EAh).
+pmbus_addr               PMBUS_ADDR (F7h).
+user_data                USER_DATA (BCh).
+wd_plb_timer             WD_PLB_TIMER (E8h).
+
+bb_clear                 BB_CLEAR (E0h), write-only.
+bb_erase                 BB_ERASE (E3h), write-only.
+fetch_bb_eeprom          FETCH_BB_EEPROM (EBh), write-only.
+power_cycle              POWER_CYCLE (CAh), write-only.
+restore_factory_defaults RESTORE_FACTORY_DEFAULTS (12h), write-only.
+restore_user_all         RESTORE_USER_ALL (16h), write-only.
+store_user_all           STORE_USER_ALL (15h), write-only.
+
+bb_eeprom                READ_BB_EEPROM (F4h), read-only. Returns the black
+                         box shadow registers, which FETCH_BB_EEPROM loads
+                         from the internal EEPROM.
+bb_ram                   READ_BB_RAM (ECh), read-only.
+bb_timer                 BB_TIMER (F6h), read-only.
+======================== =======================================================

-- 
2.43.0

