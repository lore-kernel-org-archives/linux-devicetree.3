Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805540;
	b=ijEGyeEoqTpMlXzgQAYdY3xLmtwjosUjYATrR3AIUjJegc0eKbkjHMfeJNbDMeVRMGXB
	 FEH3EwlMlCg3CzwCLYH1s0QBaCZK1tAB4JXfTSbalg21yo52JrcvnSkJ0n2hOeAV/JLAm
	 VkvZNlIcPzk4TnRnDiSWUWOCiO6AFitXrFSwB4+rPp6KQUyDp5h7w9C7pEOh8JK4PKD27
	 yE63eN8UDljFk6bortfPgEyW7ROsY6HnTlB0qt6L2/DLVCstpxKLTvJHbr+UBqSYYjCdO
	 0mgCqOyErm/vUNU4FaQ7OYKe5dL0Np9JJBeWl/TDSHn25ChNHzdiVO2VLjlrpjgWxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
	b=ctw441iEQFfy1E6gKXPWJ01eMlwEBSsJlTaP23YF89+dut/gjDMmevWIrccfHmuiCTXK
	 sSxdB6NYlEATAlGz9Qgkb39DyKijXrlx9YmCW0i0YxUdO8sO6zOfCExhbEpslJezciMbV
	 ROIrQBHdwMBi5s4xkDGvtXlbPUcR9e2E7pq0NWNTO51sCfcd/UxxXO78Ywjv7AFlHNB6j
	 zAw4eVfp3PJqxo/LVMkL/C6kYHVadDm6dd0PUp62kn5d1r5ius8SykY100LfCcRqVgAo7
	 sdtQstIZjIXHOVVM2jf/GjL5FMd5GRtcgX3OQSX4zeryuZT5xu7ALQPyNNUqIp9OhvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L35fSEop;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1PR2VpE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2318B606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2318B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L35fSEop;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1PR2VpE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aJWZ568901
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 08:38:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=; b=L35fSEopk55bG2t/
	1iqgYti3gQLD1Vs/aoktbNLNnQ9E47KCz3WW68o0oiDLC+pkiu5kK/rEC8RhB+Ni
	1FfK3uODBwBcLFaA3SXhbhwoSUrFNGCGoMBN9Zcx32XeeQSIC9BItuGH+A9DcrMe
	tP/kEJKSj0n+SS2xp7M4pcL6p24iHccMwrKv/ZKfSIM35nSHZaCAzuURN+kUxsaS
	/1KzoLlHu+Qx6nLSVcguy64FH2hu4StaURNERSWenWJgDjOnrNuk1XuSfkqHjpuG
	zfLdNFQRpNMh2KTwJ0PjNVuskKdQir7xPrzMfQhz/bfX6xODddEaZvGXxoATQT+B
	sOtOdQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2fkb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:38:59 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e521df962so10133271cf.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805538; x=1797410338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
        b=R1PR2VpEcvQlCsp8cisM470cJILcy+rLlbN3DOU2giLJJ+VEedLuIJ/ZZlkkH3Ncd4
         63Qce6tJ+EQX2GMB9virpbiEcTGqI9T885setzaOdKcrLVVBC+AxNBHAqc3cdmgvrQHj
         G+5AcqqWuy89v5I8hbZCC6jJMGD5po+yPQ5Ur28LjgMksBCbx+Ju9/FkQScsVkMcTNGs
         mDJL8q2BKK600ipJtFunZfXq+MrV7NLJIHtRIUUhwwHb770K5iDQp0jzklmR95H0tor8
         AqY/COVgJ/WJVDly7cEK0tlIKzukLHcXm+ZHStTapRZwARYSGL1UQUUAAG3BM9ypBI1u
         xSEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805538; x=1797410338;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
        b=pDTB12uD653FdVxjDdTX9O+ntIY1em+zAjuAk3++taC1H159HYpBpEDlsuxG0L+tCv
         LQQL93rI8sHVzycxCqC06V6c2uyYlJPr5flHp48Xoazjf8+uvV118KF9Jdsj9y6Xde4X
         gsOVYFCNbqPJWrqTIL6L5TW6qzBNWt2x5jplvde/l4UsuMVsYp40qUgaf/i4dU7nQVoB
         qCKD/CUXjm5Ny0oe0DUKvQcgxbqQKeqbGh9uASzsUt+XKLO0LdYTGieGckbylDp/48jL
         NxS3Qx8rq+I3T81poo1xPGvsXVJPpUYNwv3937QMxkgmxSS8EdPIfoGAq1UymNm3gMOI
         izcQ==
X-Forwarded-Encrypted: i=1; AL+hErFErFW699QY9RdU9pATkSlh5MjJz+/fxW+fleG7CHgM/9c0wGLd+QJUAHVevclQsISJFCO4NdeAG3w0@vger.kernel.org
X-Gm-Message-State: APuU4Z+TEdLq3H9nTqOWfok46h6qdyBo4mppRb+s/aghfHi0Gs+Mlf6s
	tWZh4xZXqF+Kc1uddVRqGRa8YcoAJEdqtaqzTmtPbnkjnBfBSHrVEfiLsB4Ai4ZonNNM7JRI9fU
	P1j5jQ9B4JtUNpksJz4D6DmKQ8QnqCrSiEdQiZDOTtj8sMqp4yRS/FRgcqOkE9sdS
X-Gm-Gg: AZFdTZfZhM0wnvS21BxhXBJGugXlSFcL9Sbw7UkBjwld69KfAzAKT352KagyFjNBnjT
	yYNMRVXuyu2FxqlUsuUYo2ji3AiPyBHhNpGs6m3bM2lLhZlc7KPw5G8IeyXlvc6EXgB3PO7NgVl
	NLtJkOjV1PqRC02/0U/fsrDDPIyDabiUxH8Zwk/EXzSqg1ix8DLtRWeqYHWRfW1EzL+FymPj753
	/1OODysPkZSlt2CQGdVaPR6cmZGo+szuy19RmfKVh30024u0iyh7g33FmMN5J7Ytyzk9Rli3EnI
	rDmPXEmUo6DiPv1LqID3pnSB/obvck0nqOSeFN7zLBmcLjBvHjD71hyElZfNZCjkbMCqineOWNL
	x9STUXM05t5dvl9izwogfrZlrQ8W1YM+mZWQWFqdT7JlcUM5adAUSTWCe8b0Yio/sywxIYxUZQj
	rU
X-Received: by 2002:a05:622a:8b0f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55e7da5ee3emr24602821cf.69.1796805538255;
        Wed, 09 Dec 2026 00:38:58 -0800 (PST)
X-Received: by 2002:a05:622a:8b0f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55e7da5ee3emr24602321cf.69.1796805537611;
        Wed, 09 Dec 2026 00:38:57 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11db9284sm16173835e9.15.2026.12.09.00.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:38:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
        Long Zhao <longzhao@ambarella.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus Walleij <linusw@kernel.org>, Michael Walle <mwalle@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Mika Westerberg <westeri@kernel.org>, devicetree@vger.kernel.org,
        Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>,
        Chanho Min <chanho.min@lge.com>, linux-acpi@vger.kernel.org,
        Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org
Subject: Re: (subset) [PATCH v15 00/14] gpio: add Ambarella CV75 PL061 support
Date: Wed,  9 Dec 2026 09:38:54 +0100
Message-ID: <179680553136.4962.13902875440366903540.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
References: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX1RHbvbjz0UYB
 fSSleqgIiuaiSBn1qnWcIwdjW21mqwJleYcSHqQQmmhfNJavEH7N6BfcGC0MaDoo+1ihhqXSydy
 2HrhtoEtWCGrHudBw4AyxHdy6gLS77vFrzh+kuQeHxaHlQLHEhFbQ8B/845eLGG8Mx5eUF32aI2
 k6XhhNuKdpSI+UI3HVVubY6zHEKvhwSoXvUeYrLfDYfVRgcK8uDMvadawjD9JvwdNlwVa+KdAei
 oaf2/QbQV5qtSqBT9ZimGyTdLXfMX8TIdSoXJNK+Jhn0cLbkU2ENSeibVyBRcTeRSggWipIc6GE
 GmcIPGlX07OfrIt8R9E+9rFkxIgh3pshVDlQdx6K6ulDBSVJPCswUjxR6flE1y3B4MdkciqRbjj
 ZKhog5B+XquKHjAvjfO+KDFqE2qBGmaO8a7fgVhUC0yAXI/QaRhz+1Y19pnwk1PR3Wm/iAcp2Fe
 tQSWxyWbPanxQKMLSkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfXzts3O/bFSZmi
 Mc++QOHRqXRaDIBblagkZGHOZfhwR2+5XPmWTeAYbNYj1j6oibYwabn0Z/8wIKJnATgH2I0LJLp
 rXdr7BpiHhwNc+7/oY6ac8I9KOfQhdk=
X-Proofpoint-GUID: vlj2jRfirrySEZU3gXzL40YGJJ4JJL2Y
X-Proofpoint-ORIG-GUID: vlj2jRfirrySEZU3gXzL40YGJJ4JJL2Y
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b1913a3 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=aD3tmixSahfXdVE5_dwA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090030


On Wed, 18 Nov 2026 15:42:17 +0800, Long Zhao wrote:
> Please take this series through the GPIO tree. The quirk, the PL061
> conversion and the Ambarella layout belong together.
> 
> These patches convert the ARM PL061 data path to regmap, then add
> the CV75 layout. They also request ACPI GPIO events for an external
> irq domain, and remove the gpiochip before tearing down its irqchip.
> 
> [...]

Applied, thanks!

[01/14] dt-bindings: gpio: pl061: add Ambarella CV75 variant
        https://git.kernel.org/brgl/c/c60131b775b56b770cd7704210aaf788cc2020f3

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
