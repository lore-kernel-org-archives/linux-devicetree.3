Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007694;
	b=P3RdEvok+oFvUKhj7fVfkyN4G8RsKB4On80UoGVxciuTDEW0O1O7REuRNRvZdaGgEGlW
	 Z3LEa3ddcT5g/00ZORF5hm7IisN1NNMuHCoJi6wN6O8hcGH2I6Pp91bxvhBKhQ3KaFouK
	 XXmqFMSsofSzUUwDlRoCslfoXhL36XEBbAes8y8wE+OGza5Ijk65iEFbKxZGmcev8o7cn
	 bp04borCNG/o7b7G0R24g06dgRQ+3bYxq0aIBzHC+kzQmEnyq3aO+O+dT900xo8uH0c9K
	 aBrCAIGauPPqw/DXRdG5j7MmO25Oo50UG0MXIp1bAgYxgk5Oxe1hfWiBYbmXAiqd7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
	b=eZkDr/ty878iZYHi0m8I/H+mkvAwz2SmKUNeoyXQBkWrw/34a1v6aq3qU0JsHIwcPzE2
	 3zje8rL5DQ/1w0Dcog79YzQ7Fx53xLBy8sTqi/lMJ/idCcS/HpOtTEbv01MDqfynfXfhs
	 eU1VWlpvstW0dfdmhaNIb/Opx+jDuljQxmzdvmb1hDY87xl4R0dsCF6OC4rpaSH8ROcMc
	 bkRlph4yQFVcaEEOAMcHdN8UuVF8aWMTxGHfKEXyOof4zo4yYqB6sJZe5v1EzVbECGbBP
	 ictaG7WhH5EC0EkPRAW5KG1srHR4JKf2iuppvyftkpACOyzDz6yFOIVO9TdCGGQdkwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZbE5x6w;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C89A606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C89A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZbE5x6w
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1298537a12.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007693; x=1797612493; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
        b=xZbE5x6wMwKYMNBmSv+XQdGbB6/IW1gpiKtZDmik3FpYzLan7jf86sNzxiFoEsbUdl
         yGsdxeaUCu0bMj0r2/8dMOIrLjEEaStiMsh/m1gFIsTDc0Ew3qI85ev2b1IS346aBdDD
         vp4ukMXlxOhnUYewdvWToKmOitSbrcOtDLCbWthQDyWaFjKaqbJVISq5LWv4DNSZ5KoR
         z8iTtwxn9FqX/juhgyLt8kP7Ydd/M8z27SGtvPkVbWU6KjhvEDDgTiosx+qz+pbPQuzB
         7rX9L5r9kiQT/m+qJH33j6gYd5ap8Jzk43aLQHrPzZzYe13t6c1Q9wk9gJnjif89BkwU
         6eHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007693; x=1797612493;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
        b=KAZ+66uNdz9AlocS++7q4D0k0Mn+Q+nNzpA8OjoegP5p6AWVc7fXQ5NKV5NU8DhwFI
         /Ajua9caTsHLax1IK4lN2Fe462eC5kPYP2NuSOuYg79Zo8Bq86/iWXY1I20XZjkxJO4X
         kudtyIE9yr1ZEAN03YnSKcCV7kSayelxzL9Npim4PZUWnSzpb55iVTY78XrSYH3a2PhL
         hlKKmvs6I+urBQKge0hmDML7VNlkWbXNIYnwPk+mY8NoDlCfR5vFYb0dBpTJ1DzqAqJz
         7HVMm0bQMfiKkjYtPgk7jlagWD2/w9yNoHPJhNNCeZi/D0/vtgntR0EcC/HApFBSiCuW
         gbEg==
X-Forwarded-Encrypted: i=1; AL+hErETpI1gipaRXNQBZPYjhKOSlfm1gGq/jWbjyOZ0dsDglw1VqTtLmORBTCTBd3J2+2gfUtR2rlZmecq4@vger.kernel.org
X-Gm-Message-State: AB4q+uEX8Wiq76OdZpq/VopIfbJuklMYpWCSrKKb+SsmLMwGg/Pd8JZs
	frrryDJjCcKOP3rReLdnCOEWwuf6AW4zj56qx4KjXvL5oDXjpa/y0byk
X-Gm-Gg: AZFdTZc4uHvBLbny46C3lTgM2XKpD0fjvEdYO+NsCpajxNiCzuUDybvlcA7WUWXb+Eq
	9g6iCAekS8++FsZMboDaMMHmuz3qIS0iWJ6TTRZMUOdJjo21pSXD5ZHonchsJZA6qBkp0lECS1V
	wMNhXVoP7CG1l5QX17em2R0Or9UVjLOJsfTX2gu5a9/TKqtoN6gwSKJEdhRG5eL98+CXipw0YVV
	ysHOT/qV/vnQKb0ZO6JMUrBZxF5ehO8ia/mV+HDX65mX8WhOXpRu2bvC0kJzEvOkWnMydMD3KkQ
	xQYgFesNnzAY+JTA4g0ppFfxQxPhKedaNkhW7OWWYN8B7k2563CpkqEh3Cvx0b0tkQqoAyWx/tA
	zYcxkYCKxv5y9vKbhy16hozdgRJ+HoKfG4o6p/JYE3HWyMQEzyPpCiNaQYtb7+EjtFemhgCWbVj
	3uyF1X07YaNJ9JDkHgZ/QPiZhgHGcH6AiczbFnC9beKQLW+1VlBBXm7Oh7s1j+vofTR/iDp8QM8
	N89/oCKLMoM1yjDkH458o5/RVmWQXzDTETrfwpP0bGvG9u9/YQ3Nd1V7lgQfVuCDWbXvr/8euXx
	KrVLil1D5LKTp5789NpsYcmakPnfjssmnDOa7QkJopw=
X-Received: by 2002:a05:6402:90c:b0:6b6:f22a:8def with SMTP id 4fb4d7f45d1cf-6c16d64eeffmr2334130a12.34.1797007692881;
        Fri, 11 Dec 2026 08:48:12 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:12 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:47:59 +0200
Subject: [PATCH v4 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-2-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Mark SC7180 as non-secure so user can run arbitrary programs in
non-secure contexts on it.

Fixes: a3d5fb3b084c ("arm64: dts: qcom: sc7180: Add ADSP")
Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index edb5575976c6..81aa0edf9dd2 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -4026,6 +4026,7 @@ fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "adsp";
+					qcom,non-secure-domain;
 					#address-cells = <1>;
 					#size-cells = <0>;
 

-- 
2.56.1

