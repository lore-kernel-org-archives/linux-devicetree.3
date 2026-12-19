Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679789;
	b=2IP007QeVIbEmvTvlNkD7QPAqbNz1dVV64COpeqxJFN2jripygp/VudCxHwNITw8OVaj
	 bSPLLzi++HzBk7szpvOwNbqtPnp1IC/3biYbfhbwF2G2vkdPjGo/70auYwzTJSc6kg48J
	 LsN05LPu7QO8HpGsTbZuU/yg4qoKrazHv2QtwHfC9C+dsGJLQtV536zAt9JcdjMJ9S2wG
	 yzKuCAfvD2Ef+9GMgzBiLjOoj9+tC7L4Vm224gVID3I76P50olfSFx7IVP4UxBTk3p4FS
	 y8DsIl8dwnsLrFqwRw2nmj3UMchamp8j32MDBAEXZrFvMErKndCktXgBRB03SJbCovg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
	b=Av9nhsqPOMm2aez+mZLOqpBDURABn38dE3UAamPQY2QYIecsA5BG7Yk4KHs7qnhSFIIA
	 ap7OZfG3llg98oq1332/HigYu/ugtLen8O8qgwl2mNMDBgoxqAtdh1X8MEBci/FyJFfQY
	 SeKtpzq67RslvEavdc/ZuI6tS13wj4rxz5lgLwRIPo1IvkuBLetCRIhLMm+JlPtApwL4e
	 Bfy3NrmgHm2t2jO1ZfDG1QUxnFO9G9mmuQlZoplM6Zdqmqr4++GuOQGOA+9qNoO6CzJfT
	 Eo8ab23guZXS7q4XVySY3Hy0H2OE1vzaCVOE2CYULb5necaX6wLezK0gF1CokiKauzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XM/jVtYD";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29C6606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E29C6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XM/jVtYD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6udJK2075663
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=; b=d6K7xRwLlAzlfxrM
	G+pYuYDfyN3kCzIbBgQTDvsvRwlpv3OrKLni1NJv4PjcGbCzL9XQIf8g5OlyGTkC
	9FBG0VjVSyudkxTKCySTZDa0x5TYhxoSj0dTfGGaUiH7PRUfTlodtkG7xg02fU+D
	PSdt3/o4+tSysUQEUNsxIR8lKjOKvVdKitkjDPP/FzKWWJXd4Nrh1lnbOCqjqi+c
	hKe1B926bPGdavum4qLb+dtrXGJsWHXM+34aEoyYCcxWrYoovG74lQJGxCMbN2U4
	6T2vtDlf8fS5FjV14NSg/WCW8zyVQEtxqfIBj1ueoVwkL7jcCKjlFEGTlCWEXfhm
	I/QgHQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0na5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:29:48 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921de0e4f44so8068386d6.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679787; x=1798284587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=XM/jVtYDqcHVCBtAbduHkyYmmmBXKnSaftlBNF+iavpHh4BTTQeOs7fP78L3dyEEji
         3FomdO0a71KjWHoiOWcvbtWw/HFXyTlXwtADoMbThVlrlmkCbzU+UiD6UsTKxoxOQJSO
         QTmUdapVYomM2CKbiCwCHKPfoKDxgh9ujH9zrIzqDxR1swUOEIGVjjbMqdcLQfKYEhES
         VgJhI7O6/+xtprWuyN2ydohtIbNFX1aEUf/KA+H/moCDck4RR2AE77LslzOE2+YgepWs
         taiUsjThXR8/FPAqv3bhS9w0oeRRDzxNCtuaSmFwsW22UP5km9UHhUPSH5lNF8hML9t6
         UGHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679787; x=1798284587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=o2cffEoW/5xbe5kcQWLOivZyc3SU/ZZCeVkK7xuwuYzQqPPndvR4/61smWxTSaAHIB
         5nOcZwKheyFlW8Okmvf3cqaYo7Oos8WGuNhMpoN+2j51/9gbgbB7w3RA602SxZK12AZk
         RCZXKgwdSld3Znvhvd78nB5qVf57OE5w7s8ZvyKa43SDOl9z3W65EQO4erieMOKT562C
         d2p/w3T5Km/GTWRohLNiirfzzvZCyooW0bgcv0MaCzJWxVhSLqgNWthRdervZ4NBc7UQ
         gC1q2uL+cEpvxUPz9OoWdl67rQbhnN0FgXV9T8KvOo1AmZg7wewLhRLgmeuTTVYdwdoO
         j10g==
X-Forwarded-Encrypted: i=1; AL+hErGWRo0SX/aNy8Z/VLNFIwbdT/Vk2jZioDb/6l4FiRlL4ErMBPZiE76bJefZ6UPiZqfjjEdfZW4aTuhB@vger.kernel.org
X-Gm-Message-State: AB4q+uF6ieMMLjj5A6enfr7L95NpaCBAKnhrcD8QzdDUn3G4n8PYiWzi
	FQYtAwptIbBJe4xH90pTRWGkqjFYjcVyCDO4iAVNlM6dhnJZN3Z4TrubLMagA4LtKJXGy3bPZzo
	uyDnW5yAf83vlvlePVkwdGAHeUHXTZNuRYbUP0POCxAHefEt4AumqGkxDc+JfTkBB
X-Gm-Gg: AZFdTZe3IwUT4ufdS/VKieFnKY4o6YT9CXzK1oyFSbFhcrvS3TAPOXX9KjFXagFI1Ss
	i20tWW+Jbdpt9zwzHhX+2EUNXP4GfY3R3jUlFrfHxmkG7Bzn1zz+jRusZ3P1Slgl0ReQeGN9YZR
	09FM/W3+TLyhoQ8dTsf7yDKoRaCpojjVOBwGFB+uecHPQ21bXAs3QQUYSTjGaI316Zq7e3PBpuY
	z9UdCcSllLaNmH75j7DyX1mWc8fHttYSX8Bc+CTVTC/ZvUFoeuy2NR91P6rGU4WLkMAFCX0JhKa
	AogkYgJpDtq/kV8Kh9PkWrBRhe6F6zFCFoF2p6hNLX8yYHeABHdYJFlTAyQtf5JAly0Pc/qbfGi
	KBf40I6/UfNWgni/YcFouZbqliv2PfU4WgjDHi7SoGq+TmMYv24nuX16QOW8s6u/g/4EcqfpBLq
	b/6SMT4A==
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25096591cf.1.1797679787406;
        Sat, 19 Dec 2026 03:29:47 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25096311cf.1.1797679786968;
        Sat, 19 Dec 2026 03:29:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm34411966b.17.2026.12.19.03.29.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:29:45 -0800 (PST)
Message-ID: <710a5f9c-caab-452a-96af-f7805d4b47fe@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:29:39 +0100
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
Subject: Re: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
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
 <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXwqUuiWFD7QVM
 7Ltbw3bzFZcGIE3fD67qiHZJq6/mjBe2owYENPLRJnb2fXxnSPiXq9eoNTuz3qMhXhwQnH0GdtX
 Gj5RNd0xmX+cQ2keity4X9bWLp9A17g=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b266aac cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: 1XD0gT2dQSQqjZRXBYTIP8unAb9K8K7g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXyZZWha6PdYz8
 k7OcCwtlHtslTQgIF/eF326TH2JfF9pwPDB92CmQZoAjSFF8vA7OUUfRq2MUDRHTzmRzIpZ8GAG
 bSMuOw6IZC9tilnTiEjXtjYyqXmY5WYydJ7Gk+LhbLh0BOnyFnsEixNGOfafJ59Wb4lBI6uprdK
 HAch2wJKC1TNvPdxanvm7rzFY3u/BvxIbvdy6IezkDPB+e9aCMYiDDTJlZRlsBMfQswQPcB1/id
 sv/MKW/eKHHLBDk/gzTjOznb2dyMCJWEpQI0h5HdI3e2vOLMQTrsAzmrVntKnryy3ugDBYtw8J3
 rFbtsLhMgf2Ii9NOCqQNzfCHoTvxmtgTDtgacJFfw/ObopiND6QeQyejKyI+XioFZ48RjnK68j9
 dJAF0X9Y41i97YNd2oyWsq1P3mGEy0ojSlgc3UY8IxvxIrVeR+lMKmkC1TbVGgkWxsi0Wz+6ewX
 NV/xtMMNjJs3xw+c4dw==
X-Proofpoint-GUID: 1XD0gT2dQSQqjZRXBYTIP8unAb9K8K7g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The ACC settings are static configuration tables that are only ever
> passed to regmap_multi_reg_write(); make them const.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
