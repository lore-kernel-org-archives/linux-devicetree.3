Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259289;
	b=ZPvvoHHVWee4azCR4rKXjrohVSUwzHtjQQG3efAKyFk0YfKFgs/d1MLrhAMvICZElDNi
	 YJBkdMOHLoVHDWpPhOtPrs8i22BvvmyQhI8KubinSb6b5iAGE3XsxaQzx7ABzYr7Z1XSZ
	 DUMYMQPJSBNe0Zga/8XZM5HWMkF0ArwaDxlbhDgCvDt3b/rQ9P1HqEXirkv8j9TdMxbr5
	 IdwR3E6fHCf/bFsCWvfdTxQe/ULIDP3xwHvVJFWa9MmGacvQWJCEpnvN+AShQoaXmIRN9
	 pnZeGl7Py6z2GCFLmxyoTHFpV4e0TjH2isF57KptNHV10h46KOOzozfI7g1XqkGSFFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=02LPja0nqZRPua4df/uEj0fPrXTg/bv7PRAc9TAlgvQ=;
	b=u019l8Aoz8BLeK9nZxbsMeaCOPJn4+ta+uty4lxpdm6giGfF1LXZkyAVxyueDD3jW0YI
	 XSNcKyRbBxKVENGc2PMArD/EuV4jQ+Wdi3WbI6J6jipZ6Otg5owPb9FSeG0Q3nnJtPi6F
	 StRjjn/mREnqlhtuePB1to65qnvuwJOoQUD4JHTYE0Muu2d28cYtkwLvcjJeADbY+uKVC
	 MmoZjWMgk5vIi66E4NXzZuLXf4VRif7ZSRfSpCeHS1Hxzv222SPpjZNrWwc1Xtp93rk0E
	 fqXu9rFoq/qomhco4AqozosEQQTsLoOOmf1P4ZDFmspHle1ahwPPg97/L1BjpZlyNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DbGIZqdI;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3190606A338
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3190606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DbGIZqdI
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2300949f8f.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259287; x=1797864087; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02LPja0nqZRPua4df/uEj0fPrXTg/bv7PRAc9TAlgvQ=;
        b=DbGIZqdIOUS6stDCTKJ6FqjolhLRRxCp5pnD52V8p/uAhjdoFDGT+K7Va+XZPGWWoS
         lYyIsmjGV0cVQwqZm184jZN/bWhDNLsiQT0x/ssWYbizgR/Zk3AoDEWqXmrw5b1cedx2
         KKeE+XuKSIEt43WCX/ArEXtQJjOuJ1DBvVzms/b/OGIh9xZsoYqoMS6uK44aSQziWkZ+
         y90KEeSRhhXFpWdDz2J4fhwUIzyz98UbvpZ4tmZv4peH6gQfeH13JzPpILmfWqG9lM//
         VIFH64tYNPCoeCE+OopsIO1bZ9juTIeRgY013w2Prx642eehqN8KjHTwG9X31BZ6WOJN
         3YDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259287; x=1797864087;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02LPja0nqZRPua4df/uEj0fPrXTg/bv7PRAc9TAlgvQ=;
        b=SGwDcAS4qEDL9l8fiMZZmjeGbvkDlUfF2vWLQp9jVPUcYdG36uil+xT9t5KnIpIhpl
         pLeWE2JO4/T3s4buAR6apwMkOCaOzhK496AQS2sZcksOxSxoVxnAldUVJufy9H+DR6Se
         f6ajaav4rhiDSaeS8tt2GZbqto8oeumJaardSFS+X3B4rLuyJ+fTFZper5/IAN1HTtt4
         ppnxw2qUrE3zPT/P53QOUX+eLMBp62qN1aQ+w9bm3jIjYfocpsx4p9HpHOiUh7Dc60sj
         jrQnxPZTAh6HHuojMi2QHKRxHV9uKtVDoZqWE1Z867hK++Vt8gcFf7x2NzFWJOPcb63V
         XuYw==
X-Forwarded-Encrypted: i=1; AL+hErGrVL6MjPSXEXlLbBhCnrYLVjDu5RhzmskWJGFQncWPQQD8ZYyn7oSnd9EVaUbcrFdW5Y40fc/pyYJn@vger.kernel.org
X-Gm-Message-State: AB4q+uEfYfJc9j4KYZOwr+YD3tcmWdM9j9lzJeWtJdDlq4LLuAIfbHlq
	9vplw2A8ybPk2PoFexPLEu+nxtSgk1/tpAfi79mxM5VdL6FuoYZ1KSt4W8yBvzaJasE=
X-Gm-Gg: AZFdTZfwjLWO4fXOhZ6zVUD++OBY67zQEZNo4pZksFYX8nSWh5qFyzFWVM9UgkcQqWQ
	uInsPfFDTDaY/Z/2h30MJWDe6EVLY1Kg3Io3EJ5nvAE5YphNhFya2+TVA+342prGARWsmuj3osW
	Mom9qVH9IBPmuplWsLbWugxqdGDFhM7QP5EUYCu7GS/JJZ9xChoZvHIsbdN7SAweJ1cz2Cel8Jo
	rzCpqhvJbtbUNEccTLrPoxigg66r2OMT4HtPZIhGLAV2gc3dc5BIjF1yohJ5uWMlJVvYX6kTD90
	21C0bpJxX2N10xJk407vOYtW2O/0A8ONzbEFCpwwcw047o9R0xA0drGsuMVUFud6ENc4VXvSv7Z
	nFVFwAHsKvQ/0l/NnSxPVfFtv15YuWbe9Er5uZ6kr43QQMLXcVS90u2M9GoEvQtAd3EmmRdn1PM
	ajWwO9NMTmbo0LYKPqM5FwR6noUaQKDPPshS1Ha9QHnDWXOIBwSBpwGy6M0wWL6I7/GjsFi3Bhk
	uVfz7ZQa2NYWdodUFtW+MlcZMev6xG7lyYWNz4+AdWhKwIsOuVa9lESLGsiPydKy58kEiuZ8pag
	OfS6hruibfXmW7Bml+k74m6ToJTSPxcTegYqRICaRQ7y4/ah8Stg953uIOALnwpCCtVWQc5xYVp
	Ood9amNCEpw2YbbT/FnVgwf6zxV/jD7yr4hudMA==
X-Received: by 2002:a05:6000:2907:b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4e55a8ce702mr11207857f8f.14.1797259287293;
        Mon, 14 Dec 2026 06:41:27 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:26 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:41:03 +0100
Subject: [PATCH 08/10] hwmon: (pmbus/lm25066) Export LM5066Hx status
 registers to debugfs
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
Message-Id: <20261214-lm5066h-support-v1-8-d8d49ec150d3@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=3620;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=lhAtVSbScZ7NcHIL5yjFO/UGj+AaowXhRU/r8wpnmKE=;
 b=rR6EPhXSXE3EUMSq5HR6TT0IVv5bY2Ryp4YnVA6Gc/BUNPV7B0dxaDkhFiyG9ZgHnwaZQ4Vd0
 HrEQa3v0Z2zAtc1keCqZOhAbhUpCr8iN8o6Mo0jeEaotAblm8ctONlU
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

Besides STATUS_MFR_SPECIFIC, which the PMBus core already exports as
status0_mfr, the LM5066Hx reports a second manufacturer specific status
word covering the watchdog, short circuit, VIN transient, EEPROM
programming, retry recovery and initialisation events, and a diagnostic
word which collects all fault and warning bits in a single transaction.

None of these map to a standard hwmon alarm, so export them as debugfs
attributes next to the ones the core creates.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/lm25066.c | 70 ++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index 8f0fba02fe46..1100d30fdcea 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -9,6 +9,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
+#include <linux/debugfs.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/init.h>
@@ -60,9 +61,11 @@ enum chips { lm25056, lm25066, lm5064, lm5066, lm5066i, lm5066h };
 #define LM5066H_READ_TEMP_PEAK		0xc8
 #define LM5066H_DEVICE_SETUP1		0xcc
 #define LM5066H_READ_VAUX_AVG		0xd9
+#define LM5066H_DIAGNOSTIC_WORD		0xe1
 #define LM5066H_PK_MIN_AVG		0xe9
 #define LM5066H_ADC_CONFIG_2		0xee
 #define LM5066H_DEVICE_SETUP2		0xef
+#define LM5066H_STATUS_MFR_SPECIFIC_2	0xf3
 
 /*
  * DEVICE_SETUP1 uses the same current limit setting and current limit
@@ -1061,6 +1064,64 @@ static int lm5066h_setup(struct i2c_client *client, struct lm25066_data *data)
 	return 0;
 }
 
+struct lm5066h_debugfs_entry {
+	struct i2c_client *client;
+	u8 reg;
+};
+
+struct lm5066h_debugfs_reg {
+	const char *name;
+	u8 reg;
+};
+
+static int lm5066h_debugfs_get_word(void *data, u64 *val)
+{
+	struct lm5066h_debugfs_entry *entry = data;
+	int ret;
+
+	scoped_guard(pmbus_lock, entry->client)
+		ret = pmbus_read_word_data(entry->client, 0, 0xff, entry->reg);
+	if (ret < 0)
+		return ret;
+
+	*val = ret;
+
+	return 0;
+}
+DEFINE_DEBUGFS_ATTRIBUTE(lm5066h_debugfs_word_ro_ops, lm5066h_debugfs_get_word,
+			 NULL, "0x%04llx\n");
+
+/*
+ * Manufacturer specific status words. STATUS_MFR_SPECIFIC is already exported
+ * by the PMBus core as status0_mfr.
+ */
+static const struct lm5066h_debugfs_reg lm5066h_debugfs_status[] = {
+	{ "diagnostic_word", LM5066H_DIAGNOSTIC_WORD },
+	{ "status_mfr_2", LM5066H_STATUS_MFR_SPECIFIC_2 },
+};
+
+static void lm5066h_init_debugfs(struct i2c_client *client)
+{
+	struct dentry *dir = pmbus_get_debugfs_dir(client);
+	struct lm5066h_debugfs_entry *entries;
+	int i;
+
+	if (!dir)
+		return;
+
+	entries = devm_kzalloc_objs(&client->dev, *entries,
+				    ARRAY_SIZE(lm5066h_debugfs_status));
+	if (!entries)
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(lm5066h_debugfs_status); i++) {
+		entries[i].client = client;
+		entries[i].reg = lm5066h_debugfs_status[i].reg;
+		debugfs_create_file(lm5066h_debugfs_status[i].name, 0444, dir,
+				    &entries[i], &lm5066h_debugfs_word_ro_ops);
+	}
+}
+
 static int lm25066_probe(struct i2c_client *client)
 {
 	struct pmbus_driver_info *info;
@@ -1117,7 +1178,14 @@ static int lm25066_probe(struct i2c_client *client)
 	}
 #endif
 
-	return pmbus_do_probe(client, info);
+	ret = pmbus_do_probe(client, info);
+	if (ret)
+		return ret;
+
+	if (data->id == lm5066h)
+		lm5066h_init_debugfs(client);
+
+	return 0;
 }
 
 /* This is the driver that will be inserted */

-- 
2.43.0

