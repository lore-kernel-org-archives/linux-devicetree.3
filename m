Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417180;
	b=h/aaPA+x3xQDTJGbCtGvdnf/kETS3WK7cOx/A9t9hz//c8Jm7COqd9DmtE6m+Z4pr12O
	 FhnEzZRj0cyTMis9JFVymFc0Pn6xQCx/4L6Ekp8tRMHNmUZAHJRohub4Yy1zsmqCbnHgQ
	 TJ1qKN2LEvUoGC5eKv3GPKGborneW/cEdVuU4DJAEqow+BwOJbsNorKzJsBvE1jBrUf4m
	 wBTVZHvlrT2R7BgQr1vqBt+MpMETTVMkT01PfKYCyeAoqct11qzyCWMZiOhmhrL4Tt2TK
	 p68KojbECn5KZHrovS62vD+OVyy3YJOhxCx3nX9Csr45Eba1XwmD7ru+4vTYl/aUdTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
	b=a4oP6rLNlkUNlLwVwysOsU4nhd/0somSgH+myHPcl7ZMCk474dipfoSZ9XA7PgLRte7P
	 E6051fdizMeFuEYOeVzJz2hbKhMr+GT/1mye5UrCbhdezSjbRm9oWl6mLwq/cfFtM5UuD
	 kl+KyNLLn2XrDRcQqs7rYR/iTVQeFRvNB0yNBJRRpm18QXhkQBpOqqBJjjc6d9J2NAnMG
	 TS2Ua+qs5YmfLgUsX+rk3rQDpWx2bcEzKr09C+ucOiNaBhQ8CAFFX5lQiwAVvAygLEsuo
	 LpyvfB4s394KxVvSDUnLd/rwF5WYgvIKMSp6OALElRoRq55OvDePgb19abXl8FBi4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="sDMy16/n";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C869606A68B
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C869606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sDMy16/n
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so2424815a12.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417178; x=1798021978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
        b=sDMy16/ngZVcB+rpPLvtn7i8zxQYQ6byOaWtXoSHqcHlEfZN5cYoYaO7RDZtSIhitE
         7QXUEprSf3Cbkz2vvYqQUsjewQ7PJbBFREyfI6RnXS6kX6MVG3KqRjAnzxDKB9zMwYZx
         j4COUiY1BsGR0GdpIPNAi/eVhE0NZPLuN/81U9fl5Ut8wgfkByjkhvvrokVjFB1HQKf7
         U4PqYzK4bm4smvtIqdBQhv5ZihTlUys7aP4JzNH4OC+Q/n6FbdFS46217re3oIozDnxi
         XJKGtOI9MR4wrM1kKuhAWWztWGG00ohTE4mDOlBlNpvA3qyoL7ktP/XKeqmI+AnXpKTR
         nZ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417178; x=1798021978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
        b=z5wWiMJGCHxnRBb5cvjO5t4/9370P8OqOFO607UrzwwmpT2xlbLhdcWz7GSiwnhwa4
         DwEqTRt6wCYEerlHLemRMWX22k7yfw3L5mB9hqzhiuWDBkuMI7/buY34ba+Lu5Q/Cr+k
         KxcNTi006ACTlrraNDMcqsmUSQNw5z8NqHJ25AQVlSruCV8Ftw53MnFzMlJBW5upz/0R
         sETsPhFU9Reic0a3akD8p42hDaO5sFHC2kVbWtcO4aUO3ZpTnKlz09BJP59Htu8WrpNU
         5Xbvxn1MOdg64QFnwao3qwflSOlNMhgasI+t7WTr96trQs54XJ4/hHa6BSLjaS9Q3xJF
         gksg==
X-Forwarded-Encrypted: i=1; AL+hErEVArb6Dfzg3sos8ueue/rfDLcsu/GmWOkYDGMVz7P3/HXljTsiurAtEEJW/fQZD2zpVftoRsx2lRvX@vger.kernel.org
X-Gm-Message-State: AB4q+uFWOUHVSqSwLXTbZh258wBOsHi3VZ4WD0e2L6U7iyQfo30J9fnI
	H+jiBf5CybpwR02NOKPfXGSfcSsR65ihdCQlfyKijd+7FzpluGjY+ZW8qlAWJ8Vokss=
X-Gm-Gg: AZFdTZe5e4baEE87YB44NkcafW0usK4ala9xsZM5EqEvCFzzozMoTEGgOwJiT5SnnNH
	JRdsCa6naoCxFiksjsl2/vsDiCyOil4TgfVzmFLu3liadQ9//Kt75fNMrfyZwlQY5B3S2owJP/n
	7Y/ydmS+4WueVtX/6HKrE5Qod7G5rLyHvkdYcXL/IFs3MBYWrOvIIAK6wbVgjyGAdvGhw5c8E22
	TTcCN8Pac1CkZg3/Z8ctH03l5QmQiCbGbqQiBEUKuebTThNL/tkiWXiIJRCQrHmlJFerTU6pndS
	HQhRlySIbbpsaEetqeW0KcOkbq9SFFRvNrMBuUKdNoqUwmV9nexHjYPjMRx4SExD8NauIOyt2Jm
	l8nDZkAsgOhAWtLBEr164l0KY9/ydY7LOPEH1U/+wsgbJK4RfKfvdw79qetQWipZVlsuCD0TEgh
	zQxCq2TnG6mLtfn1qRolurjoOi0ltGaFkQjFDe1tNID0zuWEpJ6cm/aWzoejJHO4ejyCN0ZGjhi
	0PTD7kbnIP6MGeAafvWPsgHgerwpeCvP9d9O30NLuVxtpG6K3Vydu86roa/h/irw93S9DMMirA/
	IYqOTi70FLN2h3rl/9PPMHuNHa2EAqwGEwgGgQ==
X-Received: by 2002:a05:6402:4594:b0:6bd:304c:688f with SMTP id 4fb4d7f45d1cf-6c96048dfbcmr1151011a12.8.1797417177669;
        Wed, 16 Dec 2026 02:32:57 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:57 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 3/3] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Wed, 16 Dec 2026 13:32:43 +0300
Message-ID: <20261216103243.345527-4-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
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

Both SC8180X DSI PHYs are v4.0, as described in the downstream
SDMshrike device tree. The generic qcom,dsi-phy-7nm compatible selects
the v4.1 configuration in the MSM DSI PHY driver. On the Huawei
MateBook E Go LTE this leaves the panel displaying noise even though
both DSI hosts bind and the CRTC is active.

Use the SC8180X compatible with qcom,dsi-phy-7nm-8150 as the fallback
for both PHYs. The SM8150 v4.0 settings restore readable output at
1600x2560 at 60 Hz.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Put the SC8180X compatible first on both PHYs, as suggested by
    Krzysztof Kozlowski.

The visual comparison used a local board DT on v7.4-rc3 with the
SM8150 compatible alone. A probe-time PLL warning remained.

With both local PHY compatible overrides removed, the only changes
from the previously booted gaokun2 tree were the two compatible
properties. Both PHYs remained enabled.

An arm64 QEMU test on linux-qclaptops b46f2b89ca3d unflattened the
DTBs as detached trees and used the registered msm_dsi_phy driver's
match table. For each PHY, of_device_get_match_data() returned the
same configuration pointer for v3 and the previously booted DTB.
The old generic compatible selected v4.1. The SC8180X string alone
did not match. This did not exercise PHY probe, PLL lock or scanout.
The v3 pair has not been tested on the tablet.

An OpenAI coding assistant compared the sources and test records,
prepared this patch and message, and ran the host and QEMU checks.

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index bbdca7d0..1b8e2417 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3183,7 +3183,8 @@ opp-358000000 {
 			};
 
 			mdss_dsi0_phy: phy@ae94400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,sc8180x-dsi-phy-7nm",
+					     "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae94400 0 0x200>,
 				      <0 0x0ae94600 0 0x280>,
 				      <0 0x0ae94900 0 0x260>;
@@ -3253,7 +3254,8 @@ mdss_dsi1_out: endpoint {
 			};
 
 			mdss_dsi1_phy: phy@ae96400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,sc8180x-dsi-phy-7nm",
+					     "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae96400 0 0x200>,
 				      <0 0x0ae96600 0 0x280>,
 				      <0 0x0ae96900 0 0x260>;
