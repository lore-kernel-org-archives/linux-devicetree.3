Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845114;
	b=J0mhnNBt0WXkb2UfYGXkT1Ku1vcAtAGq+U7fTvOMr0O2UQqcBKhIzue3VnS5bKWIZlWC
	 ZcYhvjI3ibZannkOFhU8OSBPFYUk5udaYaF/iRj20rQ33OpdVCAHv3c6q8X+6juAICkjW
	 vG+ZVIBQnBAJsmjLTZzQNoihTExqdE5z27Tnkgw8I8Q4F9WhB7TLK9I4b/pixcxBt0N07
	 d4irPZcc2wLExGYw/OqenQs392zXaIePxod5P2tB9Gk0lz/OaisPshislptF4IEf7MrUZ
	 XrGJ36VJ7Krq2cxn8bTOXeqmDPMLVBtWKMQtzjML/LpPT5sdifwbORpQtC/pS7ykGSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
	b=5fK4NfypOSS6lZs4ocbfQ1tiEPSAxx134Z3A/g73cOR+2pcQBFSVOHkm4gmW6nu4+1D/
	 6K7InlBkhrCuwDa+pNhdF6bHobi5yA8dGzx4fYCGcOyj+HKP8BpCj88MJUNLeVOFAKf5e
	 f03n6M6QRm3DfbUkLmJAbuFPGMl2x8Qc2g9sn1unDBW+EGNBRf0jZN1M78FOw7fXVWt3O
	 3CeHE7jYHVgV2qRUYrpUm6z6kIzLj1E5ry1GVsVWsgK4RPlbKuCU8ovylguTqGve2hAsu
	 FHRr0UfafaYzlv3Z2m6K4w8N2vRpg2upvaopTqInYpCwGpHwbgBZtxFS0j3L7DvzU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQsLnjc6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8xZOHGA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4247C606A335
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4247C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQsLnjc6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8xZOHGA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p9LF1846823
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=; b=TQsLnjc6AUTW0MNl
	LMAshnuypUGChTAGod7MhMxrTnV2wbOcgnxnlw6T2elj/jBC4bHmP0onD4XcJ1Nh
	DJ3IMnlZWrG+ixZAoJhGd97xcJ1UoIIlL1tyXTAD2cmIZUcNU5AYU3Aja3x+1u0t
	dl5sE09K7khA0xWzgdJ61o0FqVtcypk2XokR7hapdEjYxbHaFH4du9wwpSgrEP1r
	jDNCJnRtsQzeaZUJJtSyXcZFJonLbzgjnpWzfZt0BUjQemyHw0x9vZ3docJc7dDu
	uYQmQTInuY3S261NIYqyKSR0Gd2cC8+3vCdlUzomtM066rwaGpVtNyNGjp00uOs4
	j/xH1w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8ju8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:25:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5606ff1e0dcso3758061cf.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845113; x=1798449913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
        b=c8xZOHGA8F6Zyjw4uqBjf/MlKUOS8eH8DtKkSxHakQM6N0u+D1NZTDXXvY805i6upi
         MfwrGy1tNCjNaEjzX83VFP2QBxP7xBuPVBgrVX9lzy0SAPj6ebmBXiz47c5yefHQdxWq
         gxxOIFP3yw5+9X5m6MH4vigsFbC7WRy4o/ZhLDb1Xpv6MlInLK+JjqPB6Fo200JZxpdy
         5g5vgakNaTf5fMwbQFDB9B5t1JbRlIp9tVMs4n0d/8sO/k/bGsC/H7Ai/XBI+sFLrVSd
         icGwnhsWgRTdEFm2Q5I8SUxUoyULI0/FZZl2+covq21DkSzOsw4k81NZxT2fMXOYQRVS
         2xIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845113; x=1798449913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
        b=gCsz3cPl//Hzj8qb+acgX8lWbt7/qP7OpS3/j5oX1Yz/ty9eawrTkDWzHv+1rdPnW8
         H8aL9FBE2UVKy5MMf+P3kUglm9tt38NEDZmKOXtAFzadT8Mh40RK4hNtqcxQn7bPfwNM
         /WfNjrrTZc2N2IiyEya+eJybJdOP4ZJhAH+n0oK0R3DaGda2kSv+rT0hBdMS/Pm4H7h8
         Rgt799A981bbHJ9qyAzhoPkemz++90cP+xBp+gxhPa33zFeY58fOg1Yc30h885GimrbW
         WEQF6pUHmRGwXVV1kvoSXateodMb6zmd2QCw9or7pDcglyhX7FE/WDM6nYVWVYmjX3Gg
         VtJA==
X-Forwarded-Encrypted: i=1; AL+hErGN8peo1yHfrQvy0ccwMYVn6/FLsOU2vuzaXrZG2SzOBD8ecTuBBtkHdwKzV6w0n7VsbQAbL7ilUw7/@vger.kernel.org
X-Gm-Message-State: AB4q+uGJDYFVHY7Vu6Oxtt5b6kNou5uWmOeUY89Ie7QTb/XgDIxnCkli
	GDvoMWabXUZ90mkEp7bDiKaNIzoA0FwvVR7dzYonTYwvagizxakNS9xeUAAVJ9oroQqJZqXZ3T3
	lMhorygelVIf9P0p6+s/wo4e7X8CER+MzEGfr6Iwzv1pEkI4eNFPW8n2Rjx1GzAD7
X-Gm-Gg: AZFdTZdqYZLXvcu0yA0uKtWthg3jgUS2NXxoOZf6A++SvK+MZeJEwv+h+Uk9DmIHsJm
	FEUYhKwNSGKj6dK/1Vbe0+uEWIatwmb7dEgkEtCeqVkJzuAeTU+kVxocZ/UuE4USszxXThZMFMN
	Xzi69piTYqjct9RhGll92FU9YWXxyVaAj4uMHkSmvjBi+mvsK34ocyNeVykV3wpyIX32iGjstab
	z6ub6c0PUpbTiBWBQ6xYFrbGv9Z/1WESl9BPTMZx/iAK4jj0O37DD+pTAIXkd2gLIHFWaVe1+1D
	Ng5/KqtszIKf4bg3VBM7vDRKF2Exs6RbrdGWmTjwLv+megHP7vFxgRZVWWpjlty99q2EznnNtum
	iTqBlzo189SaHe5PFil3ME2LcYrnOg3fGeu6G3RfCtsCLvRt9ShqDTVwRvhuMqjS7kWrvnTbdJi
	nYEFaeDg==
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id d75a77b69052e-5607938de3amr67165361cf.1.1797845112765;
        Mon, 21 Dec 2026 01:25:12 -0800 (PST)
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id d75a77b69052e-5607938de3amr67164691cf.1.1797845112130;
        Mon, 21 Dec 2026 01:25:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca754sm159966166b.20.2026.12.21.01.25.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:25:11 -0800 (PST)
Message-ID: <1c9c0474-806d-4d08-ac75-a54fc7f4f836@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:25:05 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 61/70] arm64: dts: qcom: msm8996: add CPU cooling maps
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXwhobw+DC8TN/
 fYAZgf1H02IswiPfUs+OGrI4TF0xF/zmA3v92H99x447Uch0z6AYQgyVSVVpoZ13a4wNlYj0TKC
 I70the9QiHsMyIIDvoQcmuv6sUyhlR0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX4S2E40kM4Qly
 +e2CMqzOjKgzytaxic/o3Vcd2GxbNTNOpZFTqvuzAuvOEykq0RMLRNFt5nfeWyDC6g1Ja60Y0e2
 pFoavH45ST0eeuWDRCrbjJCkaKO1p5PPBpVWH5zZkrf2iaqP5fC9mW8pseqglUAnEF0OvFstQNV
 amZP33dtyaq22EmobKDeFRyIAGG9pMORc7ss8XPtAGIZcOiuDZBtYyN1u3kxS2BSIOu6m/EluQO
 nDKgZ9H5rbblT3CZECWMN0g75BpoJAuwUTjIvC0af3dr3sBR8vjMpd1bGt+C5KLQ3Kq5N0euUaB
 ZVKtJUjnNpKUYNxDR8HZmCmysBkmzomcLVQxQN18I0/TUdlZZ4QwECrmzfTdDvQWAmTEm/pxi/L
 usSEFjpKv5An/JrHywn8gfgJfD/IJPzO+GXEgn7a3MnlgoU0c6cQEEzN4a9ubyCRqNFgAMADY8S
 k9rMW8GWFtzyh43Ov9w==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28f079 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=6OmU5rNc_FhLBafAFuYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: AHfgFkmG9qoBI3-nB-EFWnDh6w6Z-g9q
X-Proofpoint-GUID: AHfgFkmG9qoBI3-nB-EFWnDh6w6Z-g9q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU thermal zones have passive trips but no cooling devices, so
> nothing slows the CPUs down and a sustained load on all cores runs the
> SoC into the critical trip and a thermal shutdown.
> 
> Add cooling maps throttling the cluster of each zone at its passive trip.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
