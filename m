Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534165;
	b=XXjwoI49shTapOFteXt16uXPcQ79/5MLFpJoISIkrmc8nA1xtztRmvnHLeM4Rk9j7/Vr
	 4W6K2i8LplkBgXAYSrTXS43mcCUzU/2UbNOfKUNufjZHPUnAIwake9Ow1jk2XwXpEUno3
	 h38qY8zcwfhoJUci20BeXeb0Ydqdk9huidTv7kgUf9rJnoAf5nu+INfRFsGb4DqjCdT0P
	 GHDavKTZa3h+4KvQESm/3bnN1bx/yOkJCZ8kFs+6Hx8GUgbBg0iU189uAYZFX3iVR6Er8
	 TCTdCfLc7cGoAIgLhFy4AqGuPV0ikxAScpg87C7Mp+0vHYrzcuKT1Tc8ok+fskSiJVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
	b=p8aj5srAfbpi5PvOYRW20cxrj7UmEQ7XeqaCM9kB3MqREMmEmkEAPhrzR4GEOupVa334
	 evUdQfn1H75bwCvHuOgYpMnEsavmb/lQUyke46nejv2jyaMlJkQF2jL4WgQWun+PixNrS
	 Qw1YIsCgwgGFe95Hj0x0xiH22PsbRRg1c+EGmsTN68oTI9uxq1SIAdNcbCb75Q9xSqROp
	 eyAN0NkKXt61x4y7RURuKd3iZg/lbqF3Kxvng/Nqs+rE7bY8Br7s+Rc0fyfKg+loco3HF
	 CfbSwwsbTdQ7kO7JZHonBmPLGwAZXfBxzMGf4mFQau2hh77MwBawPAY5JH9u3t4HUvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tgnKmBe;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C4B606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 05:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C4B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tgnKmBe
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so3266002eec.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 21:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534164; x=1797138964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
        b=0tgnKmBeOC+UcB/by+DbRmijqKTirWbTfj+/DPMNLO2TK8fz16T57Wk8+pCl0/0JuZ
         gZGoT9dFjs75mvcV2UrMyr0F9Tot9EmQCyft7q96G4BuC4OFnuFhb9DroWiU6xmlvMBH
         4E2cLFQAkUDMpETvzFDWFsy3+jYB7OUPfZdwyi1xwv+A22dM30Yeun74KZdrhRAInA4N
         +P8tM8K0k3GS9XyJgKeeVkgOhATnOe0wvnFYtNi1I482qhvyEZibV2nTnMfdu+X35I0f
         +4QDv5VK9lOxYzBuCaLTogkesjWYpjUnD/QlH1nA1Yg+0W9G9uLDvjBU0/MUbpkV47SN
         NXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534164; x=1797138964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
        b=qQZeHtYoMIE63bLIqIhnZ9kn1Spj+D7Pta/5I4jSydR4BuFCP5G7y3ccvaCsZd3/Xh
         kk44I8pMN5X9QYt4RHbXAnqXhUzGtOl+qYydDNgyOJ2977iy2JwlCHheJoQqi3j9rAKD
         KTvkG9bUx+RJblWqIufmXQO3WjrhZqRDB1DOdoUTN2OYKP8J3QWnMTdQPmYXgE8sgACf
         2lXo+LILC+F8PGvFixTCluUA+rwYZRTUG4870iH0yE8FNORN/5YNMzGAGD2zCSuqgk7B
         g0mgSfKea7T7TfO3vU68DB4O4bWKWuKewN+MnaCMQySW7IrrOQquksDvqKIBx0G+G6cD
         GAMg==
X-Forwarded-Encrypted: i=1; AL+hErH+TtsF9fgRBRnwu3lSa+L9sObw1pgOwpre0dkZyh1AlW4kZP/ukSXPHoEbjCHEl486y514lDUz2SKY@vger.kernel.org
X-Gm-Message-State: AB4q+uEiKYyl3u/5v7Mbs1jO/8z03QFiwfJcE2pKmNgMaFQU924WY86b
	BVyDyFtMpHKLNXQDRZtWu7yxZsnrjjQbmh80lknfxnBiCRo4smG/SrGq
X-Gm-Gg: AZFdTZcvKnLwXSJc1BfKYVuD2FHeAiJ/Aud7MSXk7SoHJeCEczi8L98qRet9SH7x7FW
	DVQ6dC51+t06OYqXfrPzNwU9z6txT3tEb+ltsEd5yWNBGs8gvvmjBSxxuNXrUU+JU0ZMBg2wEw4
	K9UMe1OVZHN71iBt0XeONDyA3wKQL0ltGPvGzTFAhfPT7SB+Mln/1qxU1k6gCnOuf7DAZQEVH0f
	etjECEPOWkceF848qeq6a0rCXKydn/bELS6ZGRyEHg+c/nOBSiNycvLlxAojV8sGFm1PkbENGaa
	yPklRLgMzuUWTUo0zFt4BtO9auQ/bvxAwZAUhtAxcYIEyiNIMjuNO9Pj2S5YAIPiBc+UDuBxd5s
	rBu9hgCJPWKG4rAvbB22q2V4ZirertzbKYMJyeP/lUEhS57U5PMtxYOthQhU9cOHxYBlezj2ki3
	ajQDviWmeUcE6Eryf7ivlHdZ1iO4SxWUDcYfaUkTIuxmDc2NlGHr6ZeXEYLwLHZnmX6Gd2grrdX
	RMKAt8zWmqu5AIP6ah9oMxxm+rKiAksUH/NPfLbPUD+Ht7TmJBmcQCil45rSui6+ogDRF04NLqP
	VpUsev6Uwc+GgFtAPJjofa6x74MNT/acCfbCZo4OrKZQf/mMrnmgR4DLm507+MkJeEYFSnVznln
	Pbth0VmokNMr7kXVW9bYEQ3Co6mCN
X-Received: by 2002:a05:7300:72ce:b0:36f:202c:48 with SMTP id 5a478bee46e88-38752155739mr9582747eec.14.1796534164092;
        Sat, 05 Dec 2026 21:16:04 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:03 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:15 +0000
Subject: [PATCH v18 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261206-sm7250-v18-4-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=833;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=OtKuoR3ySOVkH/ZCrsLxwkdKTJY/dBdjl4ns7Mty/xA=;
 b=st8qVEjnyzLyBzacSQ0YXVgNjLZ0dpLl587ASM4i6DQ/UtPPx2PkX3LTiWw1DM9d3atj5xEpI
 L0/8ZplgQGjBM6Q49f7oWUxNiBKgyx69xemQ/1wRzWGvHZbmATtZgjN
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-lmh.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
index ce72347e2..e1d5cb871 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
@@ -21,6 +21,7 @@ properties:
       - enum:
           - qcom,sc8180x-lmh
           - qcom,sdm845-lmh
+          - qcom,sm7250-lmh
           - qcom,sm8150-lmh
       - items:
           - const: qcom,sdm670-lmh

-- 
2.43.0

