Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741239;
	b=Z4xTkRhDPEVMAn5dOgOghsvLeAbyhrZpc34aqxBWdw63HEhBiPKMdtINX+NRylGekoT5
	 YbDuIuxSugHatQAO0jO/1CX7w1YdzyGH8rn3GbrlrQozoAoOP17uXNsg9ibEaxNpf0ZGv
	 2tSgHr5C64vK3olQzzXYtmswA/b8ciMzZGYFDXk9mFDJ8N5G4FtVdcHv/gZ+DbjG/hDBk
	 O42ft8JhgQ75lRLY1f0Jx9SKam7WcjkxOx89cSkEh8kDlzGF04osV8wVPjQsxVa/zstBH
	 3qa2FVFHrmNYnmkW9XrktQEI2REdiujde15ZtWa8h/Z/Xfp1TGjIScGMLZEk0EdzYLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741239;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6DBPhL7P156ekF3OA02StA+oKOg+IVdzPZY31pWVHn0=;
	b=Q49/UNgw7FpjXZpuxwIbFWJ8ioWeJtaTE2gzUWrOl5sWVLX8SrKrUYsMf1p7mBAYKA1r
	 V83slnp69Jjc8D4YcJH5GJI+BHhbfeQzl7MW7AAkFyUeTHFn921w+cdrjPSZUw/A+pi8U
	 E2ZeuqmW+RP1inwWaK1pjYHiARcbwns9LXWdZjmNuGopGwxamrKbZ66UWkEC4E4fG85e5
	 +Yc6TkI/KFMRcwnpW2ccQLvQzMeX/My/wnjTZJvwbygV0E/YNRGu6eMyhIK8v6AG237Dn
	 A0lOxWDfFS2vB/un/xodsx1XNptx8jaW0JN45FskqrOU+bm3kqiXlhY8JWRM6C2bQhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=U1WhvbBh;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0471606A339;
	Sun, 20 Dec 2026 04:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0471606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=U1WhvbBh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797741230; bh=6DBPhL7P156ekF3OA02StA+oKOg+IVdzPZY31pWVHn0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U1WhvbBhC8gdplesmzX1ih1z90y//45s4HuMEMuhXUVQ2+T7/nPfNEewolsZdkKKs
	 5WMXUlUH8Ge8NPhIBdzH7Ca3Zl1BOU0o6GLMPVdEKPOaRlQEB5dvkJ+OGcqSes91Qf
	 bVv3Wr+lQoWCu6cBt3gAPa70O9m38+4ROnFYblQU=
Received: from MYJGMC.localdomain ([180.165.34.178])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 86301079; Sun, 20 Dec 2026 12:33:35 +0800
X-QQ-mid: xmsmtpt1797741226tfyjmdfx2
Message-ID: <tencent_5BE7822D757DFAF67520AD0FB04615665605@qq.com>
X-QQ-XMAILINFO: MFkgsonL4eTuzN2tMEsBAxeuBKcvCRrYPyciUW0T4XnKMf2oylwbLmL/06HRI6
	 IiQHWGAkvmJotE9rx01/L/I5Q/a71WNkLJXVgxjTe5nDh2tgwhVXZxeagYQixeTzXVu1T9T/lYgW
	 i19Cn/s3mLZwy+ADtlDkXWxYUfrbKu0EwmaZ9WNVU/eZu8T1YF9hUvgadQH+moiEAzXYabySJfQr
	 Sij43+tPl9nXFEstIL3JKC8+Rt0nqDMy5ym2D2IkqudcGybj8AfAeMLpDuNKluUMtAhu1dZMphbH
	 8Wh+YKfHjQC+6F5XHbYzFlZkCItdVbRbWZNLzbjQxy5fIme+zZn/+PDhQSxFUnPRTv0jlt20yAvD
	 UwBPIZkQOjG1fa5TyJRkBXI/1kxynkfVnrc7MxhyXiMCnEXqXKHQyfxOJzDhLMeMqjTj1aUMiO/X
	 LDZosZcRWZKLG3rdrs+FvP8X1Kfv7twA5bN2+WkLO2LVvMU83YX2yM9oshyHE2WQ9sIEb53WH87z
	 JZLBz2hutmB4A0M7CfLi7Uq+43WaRwHYU1/zgjOEm+YyeZ+1K7B6Hzt/aHKUDWu16a744VHFZ+9N
	 90McJLZlgYDGDmT+LMyRBV1x49/AW9I75duhB9LwVR5BuddjD8ceRLkD7futxuWSpTQUEDJCGeBJ
	 kk6Ny1Vl70DFvaV+AuYvc6i9WiAfvuFa9AWmsaPsrm401NWRxz8PfqzT12SgvhxEqmI28qDEoGSf
	 6XlpYcBCMlqxm9weEjqMuZ+TMSWoXB4hyhb6U2rQjRCCb21sbKxRz7ToI0wwBOXJunjmgT2HN3KS
	 PHTCERoVsEewMIbGX9NLCgWFMlz5TKcAfmrit4lHAbxz0dx3U7XR2WickVmyXBoHPol6uJZTwuxx
	 QwVoaOTsmrFnPz8JB+ojmu2jxp0ZQDckbzXNpiz6PJ7s9lcIcuz62sRe/wKYX4Bdf5xYTEaYLV8A
	 OL4kbph1HvrJtkm5TUAchKYBM5AjNVGoFQ9ljuh+egZ/4dVdHLrDC2ToXVwqPnD5O4dL5Idb4rIw
	 eDfofRIp8GBVIFkAowtccVq5nMCpf51MqMJ97rf3bCi3l5zi9s+faEePNIZhNxUV8tZ0UxRNKVbv
	 4paS//
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Pengji Li <wjjsn@qq.com>
To: linux-wireless@vger.kernel.org
Cc: Pengji Li <wjjsn@qq.com>,
	pkshih@realtek.com,
	johannes@sipsolutions.net,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Subject: [PATCH wireless-next 2/3] wifi: rtw89: 8852a: Load an external eFuse map for PCIe devices
Date: Sun, 20 Dec 2026 12:31:52 +0800
X-OQ-MSGID: <20261220043304.208383-3-wjjsn@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220043304.208383-1-wjjsn@qq.com>
References: <20261220043304.208383-1-wjjsn@qq.com>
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

