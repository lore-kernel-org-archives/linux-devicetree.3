Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825874;
	b=vPl5aGjhN/+7TS+k762YcNdzs6i1Qo5MJVGzJUUxCjy/i3/YE8UGgKJphdNtK7dAch1o
	 xpTz82r3lvtW1a9F3UDCBDsJmzH0ZVCZIFxUvqDC5T+pSiGmAu6foOqIO1YSS215qAk22
	 cLg/zYs/HGrpxy/8VWZM/JzHXUSJnFULMy7Zx0/eGIqwhKvYx+qdqcOwkbx0c+TMRXeBH
	 fXvl1cmBzS97v5nG8flZmo/q7NpO4VhyCk2JGhBlz1L0kx/OU5qnhZmoNUI/zv31wHjV0
	 EM2oHuRqezq/Rlq1orXk2p9tOGBm3Q4x9BmIFUVEcisTr68/nSDSVIccqaYm2POu3nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=;
	b=QsnTkCDcCZL7LpwXBTPEEIc4OYbRoEf/7tQ9tkJz5r0VNwvDdZDJkT4KiO8CA3t2Dc9M
	 oeTtghMaPm+LDKD5DpBj2FvLK0LGoDqRnH0Uzoh5mwWEsoZx4OPpQ4ODkI7piqPKGj/d0
	 38RLwInS2ByQbA4YxRTEy3Hg6L3Rmxaaxz2mSGges8aWgxFfS+60CIiQpVGrOudjk7fVp
	 ode6mNF2JWfRt5+fYpHGLvrKZuYTgBWYWzZyO4ivRUATfHqRv9s9SpQYWbfETRBLjY/3m
	 Ty7iDDtKUPYmGlS8nJwmFm9fTTv/iJRaCzRBE4bveV2y9DpFgt4kybJpv+sY3AODZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QB648xeF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+YpR14z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6572E606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6572E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QB648xeF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+YpR14z
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASJjj1863797
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:17:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=; b=QB648xeFk9n6EqJ8
	cB7R5OlzK4Qs4qytTVmChyfavujUZpDSzQ28QmbCwsyJngQzz4dJiqbfcfm4H0nz
	Bnw97AkEP+LkRStauBu5e4d1sIQMqW8Sx3E19j4J6xWprliufmpnD8y7AR9FK8fs
	lGZOplSCxI8KtvmKoJV2OKGn7ekeIXMZD1mQUIlGKhPch3n05r9DNqvil5t/UK8B
	OBSt8Qd49XgfwVjeUVRdzzKrbdwxUy7jE2AhsUiNsGGLp8dZ69FdZbEw2l1OlYQq
	FV3OPpCVd5nRFN/JuF8/E1fwZlh9TSbck5ULqMCgUYaClHxuIyztdJa+9FNKzExp
	uA2mzA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererbx0j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:17:53 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db14716c4eso444874137.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825872; x=1797430672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=;
        b=L+YpR14zsHtHRe7dY1R+ANhX94UzND3mVy3RwLaatQITxo7UOYQERSCOV3kzWJE1QL
         0OLccfweA0UfJraWj96aSaSBRN2UuvmylyzEUmE/1puSVwYKqUPIOTlLASwbtofiNcdk
         L9UrlRjPuMFaWzXu8L64WmnPdFT9exIDlSnRJM0CHaDBTCk1Cy7Ks29+tVZO/Q1+fjMH
         xd+qRiXWcsrbCYvqoTYjdq0LntfBQ5+BTnAyUSG/upImrOIiyszR51/+KOE7PszzNfgk
         ZyqYTzNTzl9RSEFLzZ7eTMQvYuN3Pi49WOLHh73WgbSQhHar0P9LoqrcOLO792mjYmEr
         llpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825872; x=1797430672;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=;
        b=sX1HBl6jMoRiGdeMAnSueqEarla4WUWPIhJ+93F2v6gK1tru9VkgyEBnR7TquasJH3
         wmmw1EUPsx2O5Xth8z4roSMR/BtymY7ZZWzN8YQQuvUT4HOc68FtbE67FcrGsXoB0voB
         HXofKbGxTlWzviGk3S+j6k+VSvSW3jH5CZ+iRoyoZRKSwFsYKXWkkWspoLOBGDkgmRAb
         5emI92t95todpXDjUrK+I6npk+mxSbNwPjw3k64+s66hbD7/kUj1fvAnJgPCz0G4/yZy
         ZUsagi06qwmuTRI5pgALecrGan+PKZVaL2vdIDCvIJb907iDSiMHl86AJTNcjhu8f6Zs
         9/og==
X-Forwarded-Encrypted: i=1; AL+hErHOvyjgzXOxgfm2NcPVCYWoFbwGnqFI9N+AuQ9zZ10Om5iTR5CgfaPQdz8fLegVLEmeVi6wXUd0BJXP@vger.kernel.org
X-Gm-Message-State: AB4q+uEArBlVK5sx3VkGf7PPRKeIaPfv42acLA2IyG2htoKFdZyFvIsl
	uzkeRH9qVYrkKEspj4gja2U9kzr0J587XGSkhuvGutzFT3lMJ9Lo67gSsezkMemaDHXId8OI45U
	/3L7Ae/3X9sx0J6rYObuMHqjliRg79gJSYMptLXWZOablcmA6dATgm9hq4v7bKOnDR2rQ9+gu
X-Gm-Gg: AZFdTZdgayQM5jhc5fqQJ2yDvdzlTVXPxtLF/+qvzZRQu3rPd7V38sIXAmefW2Vy9Ct
	hK7W7c8yge8IDjDgefTEK5cr718mCoT8h3rcP5acW1WBbSawWUtww2vvN4zqAI7Z0I8jCNy1JDd
	cl0WfJRxvgbkZJi4eeQ5A3anToGzNyQ7R8j+gV+qU8uMVRwov/u5gD70hCBnp73ws9eEHOm62rs
	4sQYsAibgqrkA3aPnCobr43EG//5JNi3OzNYv+rp8AFlw2jbPXm3irFsJJviF4jh3tTw10tHa1f
	E9Zp44NKK46sNa1qegRpJAd2d+pqjRaxEwmMfgEmtAWK+MtHoL3NgbJDhEUB+BdNoc6xhVYrNW1
	Xeu/K8IQEVcqMGahKQjc0GrNgVEu2IEK46Nuf/vHeR+w0AUgTv5Wh6aUzmqmyLfsPQUG8OIiHQ2
	8GNbqZvb7npbiv/A35x+DeoCBG1QydVVtCdwfPdiXsr6bdaxU3L34vCzpMvjaW6A==
X-Received: by 2002:a05:6102:604b:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db3188795fmr2606297137.28.1796825872536;
        Wed, 09 Dec 2026 06:17:52 -0800 (PST)
X-Received: by 2002:a05:6102:604b:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db3188795fmr2606282137.28.1796825871976;
        Wed, 09 Dec 2026 06:17:51 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm7083361f8f.16.2026.12.09.06.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:17:51 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Geert Uytterhoeven <geert@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org,
        Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH] dt-bindings: gpio: renesas,rcar-gpio: Mark gpio-ranges not required
Date: Wed,  9 Dec 2026 15:17:49 +0100
Message-ID: <179682586203.61145.13805377291510368609.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <82760d1d522636f24cf48c451cc29acabf7a59b9.1796730892.git.geert+renesas@glider.be>
References: <82760d1d522636f24cf48c451cc29acabf7a59b9.1796730892.git.geert+renesas@glider.be>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXyE9RcMtVQ8ZL
 rxub4Cg8mfLsWlPjmMVa6UGmY38cnJ/1UcjlLR5opDGWPRb+/4r+9Ks70Ed1yf5Ufky937Dos8I
 myzH3WVyiCdX3IguM8lGg9QvRZs3OOqc/f/DXIuSlKYJLv3g7ruV1qQaCTflHAWFUSdWzE6Kpiy
 Tvec0b/L9fUUH+NHSoFRGmOLD7AyEH8Nql7TQEvbvykX91Ys/OrBKRAf66L9+IsrWCmB65Ne+ag
 jlIYL3/CAH7gwAgbHLPat8RXvCMj21XUz66a0saCvDD2C04TvDwbKy7niWv73e8xE9hAaXt2Sel
 gPxnCOivzIaYvIx86fth/9R3FeGYj22SwxBPcSoymJ11GW9b/do9bhGagLNMWe/JxFnze86GVJQ
 27JEDQBfeejHyHHjb+mgvV0N/Q30jiSViQU+3xguOVkmw8U6t0UiZ9Uhoz2rRuN2Dqm1kvMxgpi
 zqDMdeawaWSrjDnKajw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX3GxJEOLvBhMV
 p0X5v6LqoZQ8KKfzQ2097yM7m9o7wFglm2pWBtzX9fiUQ7MWItoN2uke83r7TLDZEonZ2gO3l9u
 vGzWF/cqjChYwtyAwYNobeIxuzXMuBs=
X-Proofpoint-ORIG-GUID: tbMllcycbfu0hW1V_P0GXvjCLXKxxKUu
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b196311 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=yxrlNf7Q4sCypE848fQA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: tbMllcycbfu0hW1V_P0GXvjCLXKxxKUu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090053


On Tue, 08 Dec 2026 12:56:58 +0100, Geert Uytterhoeven wrote:
> R-Car GPIO controllers are usable before pin control support is added,
> iff the pins used are still configured for GPIO operation, which is the
> power-on default for many pins.  However, without a pin control node to
> refer to, the "gpio-ranges" property cannot be added, causing "make
> dtbs_check" warnings like:
> 
>     arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c1080110 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: gpio: renesas,rcar-gpio: Mark gpio-ranges not required
      https://git.kernel.org/brgl/c/5cd90482f95b661214e90c78791b1961d5f63c9b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
