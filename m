Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761923;
	b=iRPylB7vSpBl6A28gFsO424JftKbUtCY3Uu67w/DAyi2YPeu5OrjAynpYgy+Ucoy1Eim
	 wAGPYHrEz/FarHB5d3dvTEP9HfRK95uXHAw5FJyJpexm2yrHjdeDp9mnDIJQjWSbK+OBa
	 DA+L5Db0oJkJOtteNvCC0zph85RZ9vgCPW5Z0r3a+rVeKIW9505T7bsf4e8aycFrMdJPU
	 N8VNKEUdEg5KSTSyg9gPhO998hRjvZD9O3+cedQIvj2slUlbmZbx0ivUl8oRliu1RhE6k
	 K5c5SQWFBrC2JVM7yhy2ZuUeUg/qvZbnEdEqZRHq9h7En9og2Va2Kzem/E0QzrjhFxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761923;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wdRtrtwlnwibqVF5FUse8UNhCToRYS1yZ3SinlyYYFg=;
	b=YX4bNZNwXmnHEqIgdYuHJs76P1SyAAARPb+FB4JrirNONHZcg2CFUAjDDRrQdF8fSc56
	 4f7J+8RvbriQSzvsdp+kJFBylyTYxEcJtLTnkxRBfqBXwlAcIItP5Ugd1xPZ9sMNWxZYO
	 C1kUh4c3OmAEZc+vog2sfswTtT1gL9ZnXLq2P06fj19zvbakzaMRZqt3QVPBn2YlFZ5yk
	 TMZZ6up7ZdJGKtpTd8F4rJjqGv0t9MM4sXVlqf47BrAFmpjyeg7Evk3he+L2NP4ye5+6Q
	 OwpEDHawr0oV6PJralySvZEywf4Bdrb8WHbB7EAQAxWDV96qzy8Wcm0JeGhFXbVLeVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JxPS1u3N;
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4036606A335;
	Sun, 20 Dec 2026 10:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4036606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JxPS1u3N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797761915; bh=wdRtrtwlnwibqVF5FUse8UNhCToRYS1yZ3SinlyYYFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JxPS1u3NQ0dQBcJdAbiJvq+ZjS3sEmJj4QO41AbCwfqb4uwXt4ZOjGIrYHjDHbOZO
	 NiwSjTvonj60vHx+3h5c2tBM/eSpoFsMALoDVdZAWU76But5HuyZJ/IU4DdM2HJHk6
	 iz+Uf4F8ijVMwUrzyXoO0/gJVo38XyKDHr96doSo=
Received: from MYJGMC.localdomain ([180.165.34.178])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 4A092EA3; Sun, 20 Dec 2026 18:18:32 +0800
X-QQ-mid: xmsmtpt1797761912t3w1eu6be
Message-ID: <tencent_2CEDE238D570BAEC5538AD1B905B556C9605@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnL+pcOHYVyN6m2lQ8mQPYFzl6NCDkNhWOCixDx1biCTi/5leEwHs
	 x8p2PikK0JoE7N0aR4kNnxFxFdJ41+FGaVGk7PckJweB6c/AMQjb/WykG338lghGV3zhL1q8lMyh
	 vd9JfqEOunK61QfqTvkLsBP6L7FtoN+Sxb1loDFaUDH/aDXdh2F6BIiqxJD6Y1DVbRTlPmrdhk0t
	 12ae1Bn4EAnmbgiq08oLwaSlLpW4pri9S5+DCJXCa6Jp6mGUECRDcsP+30himxypM7rhE6knyzgc
	 CKhvIKH397WNqnMrqAe9jX/AKSnApq9Zr1OMNFHoG/6jU4FgQEsSFXISvLOe6V0jNIHSkAWo1XO5
	 rSN0U0E6lJ//7WVsIuzz1HLzToose4AcRN5ty4MrxXD+ajNiIlnpS4+Mkq745YNEkIUHr1RSzLHX
	 +Q1OXGRT/jhqcppTr5MW3yJjXwzz0VXgGZAF9jNiBIV30iWLi0AzJoQr7vo9+8n3MorDLHpyn7Xm
	 EtALstn8Yn81U94lRYxELTWXr2X2Mcr3DuyMykQaFLMQv955FYAqF2dWwiwvXhHd9MgIKYTk0yQ7
	 6A9Zq8c2LbJ395gEbw0jPy5iv9zUeE66GntJcAl2mMJLyZzse4IsEverlgcpqtzVXl1jMSNbUMCK
	 DJgXkMUVFy6+TC/Qvn0doKAm+NO6AWmqeGS4qXzUCfE+/Ejpbp5QqcyYfmmB3PwxVIpg4Ac2cHH3
	 OX5aRHxrzxXl5wRSMvRmq5MMulp8k8tbk037oVOvzKc0kSihixVHElT1ajy1o1HLToU25puxCSdx
	 dhDs3ZZAXksB6oOfIwVsSHJGpSZtFSjxRQdWj/NLmHJa//RhT/a99O/iGk5DKpzXVFlVk3BQR9vq
	 FFoLYx6m5KEUUqbiDf5stt8NeGFqHwjJBI5ljxEREheJT5tmGryy4hi9u4xs1fuKFvrz3+Nux9hu
	 SYdiuOKiYu83utA1D8ipL/dYD7NG1Qb67agh2liRMIRyseIEAOxfeVs3MBgDr4BEHxlcftkCgIyo
	 E6xp4MiB2hgDKu0ITQfPOK1v8Q/66i1TlaR/9+hTGtVdVjZLa+xGXEECzJVN1EYkwtXtcen1QNKn
	 PtlhJzTJLq4QZVNsmdWJuZXC6+HW458IgIuwQZ
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Pengji Li <wjjsn@qq.com>
To: linux-wireless@vger.kernel.org
Cc: Pengji Li <wjjsn@qq.com>,
	pkshih@realtek.com,
	johannes@sipsolutions.net,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Subject: [PATCH wireless-next v2 2/3] wifi: rtw89: 8852a: Load an external eFuse map for PCIe devices
Date: Sun, 20 Dec 2026 18:18:31 +0800
X-OQ-MSGID: <20261220101831.347030-1-wjjsn@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_A65A405ED59C59E58BA9D4BAE98857D3B407@qq.com>
References: <tencent_A65A405ED59C59E58BA9D4BAE98857D3B407@qq.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Some boards store per-radio calibration in a factory volume rather
than programming the on-chip eFuse. On the TCL T20 Pro, userspace
extracts two logical maps before driver probe. Both radios have the
same PCI ID but need different maps.

Follow the example of ath10k, ath11k and ath12k, which use the bus
type and device name (cal-<bus>-<id>.bin) to locate per-radio
calibration files. For PCIe, dev_name() supplies the PCI address.
When the on-chip MAC address or RFE type is invalid, look for
rtw89/rtw8852a-efuse-pci-<domain>:<bus>:<slot>.<function>.bin.

If the file is absent, continue parsing the on-chip map as before.
Check the size, MAC address and RFE type of an external map before
copying it into the existing logical map buffer.

Signed-off-by: Pengji Li <wjjsn@qq.com>
---
 drivers/net/wireless/realtek/rtw89/rtw8852a.c | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852a.c b/drivers/net/wireless/realtek/rtw89/rtw8852a.c
index 890ce6fb7..c4144390c 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852a.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852a.c
@@ -2,6 +2,8 @@
 /* Copyright(c) 2019-2020  Realtek Corporation
  */
 
+#include <linux/firmware.h>
+
 #include "coex.h"
 #include "fw.h"
 #include "mac.h"
@@ -700,11 +702,48 @@ static void rtw8852a_efuse_parsing_tssi(struct rtw89_dev *rtwdev,
 	}
 }
 
+static int rtw8852a_load_efuse_file(struct rtw89_dev *rtwdev, u8 *log_map)
+{
+	const struct rtw8852a_efuse *map = (const void *)log_map;
+	const struct firmware *fw;
+	char name[64];
+	int ret;
+
+	if (rtwdev->hci.type != RTW89_HCI_TYPE_PCIE ||
+	    (is_valid_ether_addr(map->e.mac_addr) && map->rfe_type != 0xff))
+		return 0;
+
+	snprintf(name, sizeof(name), "rtw89/rtw8852a-efuse-pci-%s.bin",
+		 dev_name(rtwdev->dev));
+	ret = request_firmware_direct(&fw, name, rtwdev->dev);
+	if (ret == -ENOENT)
+		return 0;
+	if (ret)
+		return ret;
+
+	map = (const void *)fw->data;
+	if (fw->size != rtwdev->chip->logical_efuse_size ||
+	    !is_valid_ether_addr(map->e.mac_addr) || map->rfe_type == 0xff)
+		ret = -EINVAL;
+	else
+		memcpy(log_map, fw->data, fw->size);
+	release_firmware(fw);
+
+	return ret;
+}
+
 static int rtw8852a_read_efuse(struct rtw89_dev *rtwdev, u8 *log_map,
 			       enum rtw89_efuse_block block)
 {
 	struct rtw89_efuse *efuse = &rtwdev->efuse;
 	struct rtw8852a_efuse *map;
+	int ret;
+
+	ret = rtw8852a_load_efuse_file(rtwdev, log_map);
+	if (ret) {
+		rtw89_err(rtwdev, "failed to load external eFuse: %d\n", ret);
+		return ret;
+	}
 
 	map = (struct rtw8852a_efuse *)log_map;
 
-- 
2.56.1

