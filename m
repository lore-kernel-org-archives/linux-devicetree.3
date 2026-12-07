Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638721;
	b=K8XsLziTAItVEATylEkulo4FPqjpH3rJ8qPQvcNShIZ1yo27cKpSM9sztLAJBaKEMkeG
	 GNViKu1kxaNxICSFkNeH5uwaV1+T7lgC2gSR0pbQS6XA0MO6Oglfv0OCXTvlLNimRzDpC
	 80KpQzyORGcCgmS6sBBgy1ihtnLYSnGbFmyBKWo0WjuTdd/XyEqneEKnIiAst8Nni3Qu4
	 DDC6YlEEnde8Tn2QrKiwK1buQHEGqRSR+VyKsz//Ne13dvMQk733L1t0gMU7PEo2diFm7
	 H/Q4kkZCBt+XG3nvmmgn3F0B+i7oaJs55W8RiJH2tynX7V4e2N9lreuFqo4pxvspH6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=;
	b=Cp445rPmhAcDfK61pdDQROy7qlFndfnrr7tEblkBaDlCJ0NUshWWSU0XiWcp6Tr0yedf
	 m0Pva4Gwm2iUow0E4IjfUFfHbHGlJO+Ogqe8su+0KDT1RkBPTtw79T17b4GdciVXNUJQf
	 f3cgo00BPuRivvF8L/X/EoHk1MEZw/hkM7gv9JnlAOxaggEC2cBiOStcWlIg5ca93EwL/
	 pp9ahM0VBIpurPalRKz0IxGaiRn+t9QxMtMZE2Q2iEjCcwqQSSGmsFCQWTn+brur8p/o0
	 rFfgsaTNLrVjfknfs9vYWcAP/5iIMqtjAU/7ztmZkt4iV0jPVUycbIE6q7pcGwz1aDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyVGC0rt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8HmQrk3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36069606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36069606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyVGC0rt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8HmQrk3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k1Or2543451
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=; b=YyVGC0rtBxi40uVh
	g47GDLuvVt/MBDaJ9DTQsnySK7/ZS1YYFH3gxKeYCFb8RkJeslvQ7C2EkI49VHU2
	mu1DqW3h3e6itbSR+mEbRBNI+56fBaQJbgbvsJAHFQfgLdCbh7x0RdibjNF5GcgF
	NpxXXNsZv/YOh9iYQheyRZAAcb3gYkT3gGEnX7GcUAyKpET2tcMlwrD1wLTcP3QL
	wmaP8Zxp/WUVpSrPVrPPKzUVprh0RPcosBMpVku9HThgRHxPTLowYxIFYLWuQ4j9
	r0jBbKI9hXS2G+QPFNNoCcHbyAH8hDkwxz8GtOwsF+aKUAwG1aqGoUTHM6BMqLVA
	7lPa7A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtq1wd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:18:40 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f20addba1so485718585a.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638719; x=1797243519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=;
        b=B8HmQrk3YaSUpRINBDeB0uL4jKsEXO9FERid1dHrFJS32jRle4OdPul6tQ3136SRSc
         TDDcxnp9YYIYGLUIcpy0wyAGiM6Y3V+cjq+99ppqiFzkhOshh9ktuPMC4S+J68xAgNSK
         eIoKfPJla5iYNPb8VXjBL7lFPHPBxkz/JDNeqSyVRRyagUXjvPxnVU6dKyDX5mOwX/Ed
         jT/Vb/NsjWwyM4sZR5OrUHJ4IjRi//ve2aTCwlm2bL5Wvijizk88QtoIfHGagPO7cuqp
         jTLeGhowYupCH/1UBzo4y2CelY4tz07LEETvLiyg5dkR18LvMpgyTCXTGggt+meatxJx
         mkwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638719; x=1797243519;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=;
        b=n6dWIWPNUqk+4CkW9nxAbfrJsKVoPaGW9aSGGcZzg80CBhuSkQ3QA9YTgCJbw9cA//
         gd0WId/kQCTSWYyFrxPLFwJblGEktLSW20wbAFuElkKp1BJlwHGIq0WVXmXyyfRb9XKm
         ir2YjBCF9sn2nxVvpwxjtjiXQFvxGM5S33evBaFthBq42+qS85qLMTYyWZDhYDsPyIaD
         1JabN36YRaQHkEQAbvxHlI/figW3bH6Mw4hkdrJzWCfsaeh2AHS4gKTZu4ODRhwYMT5p
         OrmJtAQPMVh1RcJsUkAaT0822u+d4VhpaoZhrYQ/6tIhlz6rE0X01/OLPppPie5gdrSm
         V6yw==
X-Forwarded-Encrypted: i=1; AL+hErEbmIi3fWC18erW8UXb3c0ck2b4M98ZUSbow/rL6BkfyeCo1swkR/MWfSx+vUsvB/3t6rWH2RX9BcmK@vger.kernel.org
X-Gm-Message-State: APuU4Z/K6LN9W/K+5zlJjhSzDQc+Ht7QT8qiief59LX7ExSlljXerNYM
	gQAcRCdjnOnz7p2L+Hy97/CK/BF7VgQP6YCL27SVJSWd8nZ6/XDxe25ZUcRMSJe0Hq628s7DtYv
	RSNtIcBlvoCpqJwZT2AozFQ7ifF0qcUI8Rz9ohtDa69hJ3ddZ4OWvfl5bAaVwuNzr
X-Gm-Gg: AZFdTZfOpXI+N6fHBwdteQlGbfxW23Pa3LhCk9ejk9YAVRF5RnAP5sYqep3GKCsckBo
	WdsMzV//XC93N6RBpsoX1tOx8RQx5zW9Kxcvtm41MIrUVeHDrxB+VHT/asw/Xoeu7sQnwRo3wlF
	b5Kggpk4GLsNcwxXFVbiVdX1iRY4go5Z0RpOhFm2toVNIBajlA7nr+qx8/S4cDg2OBuHjWiNBXJ
	Sit1NEQiKvaePMuTJXwgKggyuQ6Fe7M6EKIK2ZCKLgTByHOTLh2b7KNv6h2Mj5dmkcMYf1X/dBp
	6Y5t6TfJ2C6ZQ3arudPyc9tgMYhOZyZdFhjZEr+vBrWADUvIZjr2T1e1CjPz+ifEd8qYDaDITbm
	214JsQc8UxB+ooZclgDgmTesRHo65Po44QbyoUcvojx9/XgTE2lHYx8mEi2ubTrSB0tUXDuecFu
	duKKTUB9s/6+odYzf9F3+2kCO2AEipdnpxNlLcysdO/F1bNZbROmitfj1DS4f18w==
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr1523229785a.45.1796638719572;
        Mon, 07 Dec 2026 02:18:39 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr1523226585a.45.1796638719123;
        Mon, 07 Dec 2026 02:18:39 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm263304645e9.0.2026.12.07.02.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:18:38 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Cunhao Lu <1579567540@qq.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: gpio: rockchip: Add RK3572 GPIO banks
Date: Mon,  7 Dec 2026 11:18:36 +0100
Message-ID: <179663871345.34589.5703432060919868148.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203-add-board-ok3572-c-gpio-v2-1-8198accf4fe8@qq.com>
References: <20261203-add-board-ok3572-c-gpio-v2-1-8198accf4fe8@qq.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX/X8K/Xyih2+L
 OZjZDrFiMjH/HRZtaPNcyNHPptHaRe3SFh2OcoOv88I1JKy3eNzgnlo1h3Ck+OqfeZjmOGRSGZR
 O9Q2edBPyjmRaJCEcp0PdqOu0TZ4ApHZJQaIZnbd7QwDcbG86EqiOcHt/YMP30dP3bjHJ5VUUI7
 pzdDV7UDLyea4lWOcrCKmYCR+3QYKtp0RWa+II5vA/MKNNbGqvrLuUi1daUZEzcZS7SwNlk86l0
 W7ShhgwLzKGDY4oyXBxmCxIwh9kCTH0tMsLcC3Xp1yehEPFNaF2XbwobLtxbYNbjfccn4Uh/zLA
 ttlEJe0MIyDl3ZqkQR1xfYPhou05YKjNmnzSGr1RUx8z5HAjhkNBUesEMUHZ8pnpt0QL9UqnRM4
 nTCkL+ZXHBmFv5YCJik7yGGBhBBYpLcGnPXQ8fy20wu8nLlkSErMhpCkeZOK0hsJO2VsT2EGm6r
 zMF0l9Ob0UNZSo56Nbw==
X-Proofpoint-GUID: GoBi3jvDN4J7dxjPo0K77HEIECBED6io
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX6A0FmjR5NqQN
 du/ZH5FauQB6krVr2m9QUIPzEMalSPn/5uk1GKBgqWDakqAlmUgJ2kw/6g2UCfdHlrYKBOFN34i
 hO0y0A+wxa6LJWykF1YCeC0T8GVAeAY=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b168800 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=niySDSfwo0SJVJIX-o8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: GoBi3jvDN4J7dxjPo0K77HEIECBED6io
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030


On Thu, 03 Dec 2026 10:32:48 +0800, Cunhao Lu wrote:
> RK3572 GPIO banks have four parent interrupts and a separate debounce
> clock.
> 
> 

Applied, thanks!

[1/1] dt-bindings: gpio: rockchip: Add RK3572 GPIO banks
      https://git.kernel.org/brgl/c/65a35454e527d065579a56dea1dc625a1916fd9a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
