Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741235;
	b=tyOtA6TdGNLUfNY3g4qY3KdT1KlIzOB7ly5xVx4+AchVz0+UHPo07Ne1KbpFPahMIVoj
	 hxlMqCaDnbO3J5G9v1tUJSKKDauEb073mzBdLdkMMUFZegTgl+RZIcJkT3Pw9iXLrxt0e
	 D+uPOTQpcPQ7bVT5uziBbU938b1EVSLwJN8m2kC29FEQFNa9rXrQiT49Yf0F5unDr4ME9
	 Q32mfZ7E1wRHg52WMGhP0zwm0cays8ATRo/tx0fGw3K9VVdbwfZzZ9/VN+A8pMHaOwMXD
	 ERPeLhPEIiO6R/uBxnajreTU2cEN3giHshDe3oPrcaZKKyCz3y0WTOKMfZqot2hSbVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741235;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VhDy2A+0vjw0m/U/BDNhIKpT4fp9XXZ9B6mDE3G/OX4=;
	b=iVXlzfuUNUQcppOmBAY9gU4nHyeHUxiy4D53epc9E49ymSKx03QrkaSYwwFeGE8THSxl
	 vFnXpbweQ7A9W4VgEsVs2y+LssfNJfTn5IlGFPAn0vld/g/ENx/OfJrPx8cnTPbc0zHN6
	 naanmwmt9hXK824nr5BOGLdHcdVP0jWeO0pD5DN6NQpsawpVSyIQi7koT7BSXh+eVIDPl
	 XR4w40H86OAPNIlxuubPMbDcSusONACy0EayEIpiJCIFJ2D0PlZQvF2RAyvUIm3vqJL9+
	 PwXK6AKKxd1lbmIyQkuujq/umPGBeWonMiUl7Voy8l87Tqm7BFQ1+D5+lRL4uAmidOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=aS0QgcH3;
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46522606A31A;
	Sun, 20 Dec 2026 04:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46522606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=aS0QgcH3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797741232; bh=VhDy2A+0vjw0m/U/BDNhIKpT4fp9XXZ9B6mDE3G/OX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aS0QgcH357kFP6ZD2Jy+NHCIuSYtmv4Y6zwaDmC8AN3vXQzNEVtHObcRRdKkH1Fh3
	 bnWQLO6FziTMuAYKk2OsYKv52zXbDv1zQzRvOxRoggRdVQFGyT65cqa18OCk2UcfEa
	 P8FnNBf9wW47cFI3OFje7Yic1f3TH9Aqdwio6vuk=
Received: from MYJGMC.localdomain ([180.165.34.178])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 86301079; Sun, 20 Dec 2026 12:33:35 +0800
X-QQ-mid: xmsmtpt1797741229t01o66ie9
Message-ID: <tencent_51E435270D03B040557D16FCA224356A5A05@qq.com>
X-QQ-XMAILINFO: MzNwb/pqyJTk7PwXyrd2L2/53BvZHfdSbo3Ly63xA/AG2Gdpl2J3SIwTHBfm0e
	 z+ranWfsDn3GinAlSDgp45cAMlxC0+D8j3apE+Li4VM8d3BQciFZxw/xOeXmSW7KNAgQvwEBqNVh
	 IM2s5cSbKPYmPm8VpPisL3y+zGKqUr9HCIMxSgDuZSSiv/adbtvd45fAOh501pHErwKSUtJ83T4P
	 jlVW5It1oxCaRYEHsjpQ1qH0ujbo6f/IhMk9uZAUB5XnpFpa2NbHqgQlq1bQ/OB6MBoYCLtexzvr
	 CDIDpFm0XHiBZWzYwAbdobKvtdnCQXLKIj+JwAW/ho5wglUpHFygJ44J2m2Ka1dlAoTJn73+3+9V
	 IMWz2SFQYGh1LRAt6dfIG7cOVOMocwmdjIjgXvp3WkBg+pug9pRbr+/tJpX2xOOxr0bsQFQJxwYN
	 QfeLf+DDDJPzfNMfenFhomFhJCwoTDouA8suCknDCEMIR84WTEk4dgHBG0Zyr/gcwIZA80Btoriy
	 Zj5esarE3qQlxZT3qqHqYPfyrhmRBpfFUSxZwCDMPP15CrtBsCe2ljoBfYJrribT6kfMKEV685+e
	 L/f/1rSjHGS2wn8zDmmSrbawywYS40dL7GtVWKdc8zZrzdbO9XuDlcx2G7GuF0eO0G7bWE8M57DP
	 VekBxgQpKOw75JEsK2e3WC0edSCYtfVaVztKXHMQh0Re7sRESQgo61krXUFSLI7DiicC/Lo7Bnf7
	 E9Ct7kU3o3fc0oecOJYJ/djGyBS3pu7nXSGJLDCdm8CpDdBJZhwG6MoLEUy6eM6M4Dfc5SHjQCC5
	 1fo7p1iYnxTdoer7RhfWiy+Ga/7QxsbyKT5G6DcQh54bVsIEf3KWsZOeaKCGntHFksJYxzBw8cfW
	 uW4QJGlWycDxRkIkt4keztL+Ms7dMpIeYoeberHNdSiYTGY0Fye0Ezry8kQgPo2D7mIYFUUeInv1
	 xThYG+hEssjy8qCpolQBx8cW6pv5R3agKNLgHdh0myTQdNGuIdipQ6j5W9URJ5EgcY6EdWe9Vb2E
	 OUx69swwqSY7Eq/PMbxaEAJUgHQCOswlWklD/hwB6xgokgsW1F/bzwX+xIyP86aTMI0nz5G4v3dl
	 tNeQb/8K1CnkaYhaMYxip0rBMhuH58T71BXbwA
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
Subject: [PATCH wireless-next 3/3] wifi: rtw89: Honor device tree frequency limits
Date: Sun, 20 Dec 2026 12:31:53 +0800
X-OQ-MSGID: <20261220043304.208383-4-wjjsn@qq.com>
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

On the TCL T20 Pro one radio is wired for 5 GHz and the other for
2.4 GHz, but both advertise both bands. This can lead userspace to
select a band with no usable RF path.

Apply ieee80211-freq-limit to the per-device channel tables before
regulatory setup and hardware registration. Omit a band if all of
its channels are disabled so it is not advertised to userspace.
Signed-off-by: Pengji Li <wjjsn@qq.com>
---
 drivers/net/wireless/realtek/rtw89/core.c | 27 +++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index a2e67167d..0c144f79f 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -2,6 +2,7 @@
 /* Copyright(c) 2019-2020  Realtek Corporation
  */
 #include <linux/ip.h>
+#include <linux/of.h>
 #include <linux/sort.h>
 #include <linux/udp.h>
 
@@ -6559,6 +6560,30 @@ static int rtw89_core_set_supported_band(struct rtw89_dev *rtwdev)
 	return 0;
 }
 
+static void rtw89_core_apply_freq_limits(struct rtw89_dev *rtwdev)
+{
+	struct wiphy *wiphy = rtwdev->hw->wiphy;
+	struct ieee80211_supported_band *sband;
+	int band, chan;
+
+	if (!of_property_present(rtwdev->dev->of_node, "ieee80211-freq-limit"))
+		return;
+
+	wiphy_read_of_freq_limits(wiphy);
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		sband = wiphy->bands[band];
+		if (!sband)
+			continue;
+
+		for (chan = 0; chan < sband->n_channels; chan++) {
+			if (!(sband->channels[chan].flags & IEEE80211_CHAN_DISABLED))
+				break;
+		}
+		if (chan == sband->n_channels)
+			wiphy->bands[band] = NULL;
+	}
+}
+
 static void rtw89_core_ppdu_sts_init(struct rtw89_dev *rtwdev)
 {
 	int i;
@@ -7690,6 +7715,8 @@ static int rtw89_core_register_hw(struct rtw89_dev *rtwdev)
 		return ret;
 	}
 
+	rtw89_core_apply_freq_limits(rtwdev);
+
 	ret = rtw89_regd_setup(rtwdev);
 	if (ret) {
 		rtw89_err(rtwdev, "failed to set up regd\n");
-- 
2.56.1

