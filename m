Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335918;
	b=zfbs38PLFvYT7wOCbZBs5n0sQKb+egM1pZLtFcVEOm8vSGFfisMcKYO5fl8jxM9dSHuU
	 DeF/kJkmJZTBXAZveTIWPFy+PqOCLMSPHYAK6/EV6JbMJNZE/35dOmr6aM3822YCibX+N
	 iiJfUqD51ZU3njiDBmJaKPlzVULeY6w7Xa1psycsqrIheM1BkaVq0RwKwbaWXfxnCPJPa
	 TcwSHhpZ5eV4nG5EeqgWdpAF2fgYNAfXGrrtO3RxYfPFDzShx/EZDmFijeeU04mO8nI+i
	 +15wiR1jtYWrWWwIMaK5G9wr8VRe8zMJkmjLck0IoqnaMYlphBZnWFs4eu6jzBGTYdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rP05S8ekExJy6JWthGUR0O2HB+XFkT4ApZm6bPpOUFg=;
	b=GmWUZCbv8aaqg9i0pBH0guHUH/EuWUHRv7exJtzwlJWZ9Vrn9lGLnmVWhPo6ojjcei2N
	 Zs7I30576lsmtducZ5p5xBVXfm8ulxjZM5ESQ7kXIkynB7t3HMhNKvg+SC0PWKDyVBCjL
	 xSdo2bqlYbF2kIxSkkJJJutTFgn0Nwlzywq9/8wRauojhfqelODjT7whIl1bqo0T78dzk
	 faavJdrs6/5OKZ92OYySlcSOKq/GNc8qcJQzfXkUjagjxkmzB+XSNvOimYYCROltyXnjA
	 I6LKBoMNnblH7ukBYwQ31U70+lIW5MNqxNr0NMhc42sAsflOE+Ps3De7iRvaUUQKKuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FBVmrUPO;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832BE606A337
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 832BE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FBVmrUPO
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55ceef2408so99603766b.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797335916; x=1797940716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rP05S8ekExJy6JWthGUR0O2HB+XFkT4ApZm6bPpOUFg=;
        b=FBVmrUPOLgshB0FcId5+0XuHf0px9/NAxYqyPQbJqedDeq5zy5/T03yprfS14f6Abi
         8HwLBkZ+kEcPWHtxxsDC3xl+3Ggg7F/dcEK3fvYmhiv0aFqTtqQi5aUVI87ZKyiV/UQx
         haeSg9HUalBCEtLcq68BNOrbmKxKEljezqwRJKtFI+5jLv7BKIffoMn85bIYiy9Bl8/t
         pI+hP9adPHMjMOrJq2btR8Y0ToQ2Wh5bRWUGRzLA7FabmwKjumBDRxGX/glTlTS32mmt
         ZvqWlHBmx6yMsizrDiPo7OiKJiJkRSnWE2yqcv0BgrFHNLbnPI45UggG/Dhn0ct9gd44
         UZtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335916; x=1797940716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rP05S8ekExJy6JWthGUR0O2HB+XFkT4ApZm6bPpOUFg=;
        b=mHfCrYQ5+dq9nlYs6xrdLgOgbsC0pQcFlXJBdSRZGdJ9RNokIziMhzRLhmF1ZY2P7T
         K/obgztFi/3EF3LXgCdwv+ZfNbeo0nZYlNzvrLMNXaxlCa7P13qiFrW7nKtgViCvdLJv
         ZiCw9PuNMMXFVEArC3oH+EM3dbE7HrtOfDxkmy7M24MGYEcWApe9E8X7XYxNs469mDzz
         b60outqUbBFxRT+kKmCXIlJmrvtKqbzl04PVMCSYnXGALu5Ny/z7MOrOUSTpO4DxQOEI
         ZFQ7Mkjk3sMhVczQR2leiq5GHQX8I7BjxX9mffNdHZC39jUBVtcIwVN6yeIXlD/s65Hn
         fISw==
X-Forwarded-Encrypted: i=1; AL+hErEpswTwuMGo4DKgQ4JXfcA9GpihGBsxGsjrumi/zY4wsgMDHhA6EWruGCYn4NNVJiF3f5fERbKxI509@vger.kernel.org
X-Gm-Message-State: APuU4Z9UazY7tsCNipP3JAwrDEWSaPlRkSaSH/UTHUeV6yZqwgMeMQ0M
	bWYjP8pPxVnlMrPd455MobDk/SyVyiNufE+mvkvAfM3Wm67bi4Z81yEoyP2HGlb1QII=
X-Gm-Gg: AZFdTZfjHclDgQzmTZjCrQrutOKIQx5H4IWsDKBAGCirIe9MNBgdJSvVlVWwwDkOri0
	RKIgvv947K3na8elU4YEFNwd4wS8riKdqLlLhAgGPc426ybw7ww32NlT65cSNXLinCQB462c2RK
	akjkKELWwfjsF9YSTzUPHWGk5IjX5O3v+Tvx/R0PzW7ST5A6sYtxeDDMp3A1X5T14DnjZp0lBtm
	SBm5NXIcvtGnxuOwZrrEXH+yX0jaaY34qKFdYF1mKKVO5F9CoXSxG7GDx7wRGwut5jtQhUMKgs8
	BR3go4LVtGl3ADfDWa/JCeXoWGqpYosJidAZ21AkKRAjRgUZ4HqTygH9V1n8sk7y2I4t6ELYQKs
	u3P9TPRkSBogJ4inaOQtkUbdGq+xJQPvjQ0KthE0Hg5MDs0Kz6pmEqvNCTUM+W2ish+4ECd9Eq5
	bGOgCLnQeoZ9lpyc0Vx7lGIsyTY4TfLFF8ib956HFMoqW9CuPth/yv0oIy0A72YrrQQogg5jw8v
	7VSBWTm5atuTJTgKfLRO8aRzbC0Lf2kYf6VixaiHs9AXj8ZXogaGMh0T9r5WgpXt5qCXnsQLSoh
	MaFwQaaa2MruDat+pUPdHq599ThgApAgdgY83A==
X-Received: by 2002:a17:906:7310:b0:c52:750d:881c with SMTP id a640c23a62f3a-c55f3bf1f61mr657035366b.42.1797335915628;
        Tue, 15 Dec 2026 03:58:35 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578932e8sm50511666b.64.2026.12.15.03.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:35 -0800 (PST)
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
	lumag@kernel.org,
	jonathan@marek.ca,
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
Subject: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Tue, 15 Dec 2026 14:58:27 +0300
Message-ID: <20261215115827.1302369-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215115827.1302369-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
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

Describe both SC8180X DSI PHYs as v4.0, as identified by the
downstream SDMshrike device tree.

The generic qcom,dsi-phy-7nm compatible selects the v4.1
configuration in the MSM DSI PHY driver. On the Huawei MateBook E
Go LTE (gaokun2), this results in a noisy image despite both DSI
hosts binding and the CRTC being active.

Use qcom,dsi-phy-7nm-8150 for both PHYs to select the existing
v4.0 configuration. This restores readable display output at
1600x2560 at 60 Hz.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
An OpenAI coding assistant compared the sources, prepared this patch
and message, and ran the automated follow-up test.

The visual comparison used an out-of-tree board DT on v7.4-rc3.
A follow-up RAM boot used this patch unchanged on linux-qclaptops
b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
matched the patched Qualcomm tree byte for byte. The live DT showed
qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
and enabled at 1600x2560, 60 Hz. The second run did not independently
verify the image on the panel.

A probe-time PLL lock warning remained during the visual comparison.

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3183,7 +3183,7 @@
 			};
 
 			mdss_dsi0_phy: phy@ae94400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae94400 0 0x200>,
 				      <0 0x0ae94600 0 0x280>,
 				      <0 0x0ae94900 0 0x260>;
@@ -3253,7 +3253,7 @@
 			};
 
 			mdss_dsi1_phy: phy@ae96400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae96400 0 0x200>,
 				      <0 0x0ae96600 0 0x280>,
 				      <0 0x0ae96900 0 0x260>;
