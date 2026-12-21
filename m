Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845440;
	b=V6jutG1x5UkU54TIrtQ5als0/ZVlwis1fPUegxBIcm79sfe0AxXmvjLZOTBPTgEr21K6
	 fEwfo4S4lhvxGfo1g93Dni+QWSFIyxhSHE6qYqBc9bfvjFH02McI0OXeXFcn+OZDU3S48
	 fMkuCho3TiQifdFBtZtjLhijBi/rvmyRHH1UDGJHcHeY3qx86j/7fpvAzI5I5lavtaRJ4
	 Yitp+/ErNEKVUc/ZdoHJah9y8J5R9uG4tEKESTLel4yvDCnYXxfLnreroVxJDX25/YSvJ
	 4PCiSXduIasrnA75/HF5WBeb4a2hLNnieH1Ytvhk0oq/h6vSZ8AI5/poXTiTjPigSQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
	b=L6S2JB27q8gBoTYQ0LwJAGf3pUlg4y5tDsOSmJTE7LUpdQn1p7hVqD5ot4MPRU4KVmdO
	 4vbEEY7ou7jRkQMJv3CrantRag0TizKHubQaQsOYERv/CO9WyJLeH2omg8H+vR6cEW5J2
	 IvbifMS8NQoBmbecKu/GObGss0ngEYX2BVrsHOKUoGMoRFnZBCj0gGK4K9eoMZorK5O3M
	 IMsMdk8P8yaHUtAhpMGVY9NREzqiMW3bIy0qtq/qM6ErLA03ENF1smBcdnQ3VepD6jvsB
	 EGBUQrOA+GQVNWugfhxlxfDGW11nQYiz0S9HpOM08ymsE0QIUKz7zvk7tI6IdR4w3CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=At2bJCWF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69FC606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E69FC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=At2bJCWF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9798S1559194
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=; b=Dgu35qfy7ttNDoNJ
	i4SwIkC4gLCSdJby3AzNgVrMzYQ+Es82uVRFpGFiO1/i3b7eVRujneCuK6m0I1SM
	+0KBfmJJsI/fxXZ2AcMcqASyZsFvcGk+YBjfsknvsYOw0Ii+bKZUSLU+SMqB1nYl
	oGJzlh3uLU7RGUtY/LN9zlZH7DHqFgq7ghdsXokAtX6G84oXWRmvn2FwiEq+rBkb
	Nsgw4Xkd5eqwZxLZTfDJp9cAjlvdARryaM21frtBAWSfK296xPKWvycsrFzl+qKu
	AIZ72Q6kCf4qcEm39vVCdaU1V10GHTQ7AkmHu8DWuho+Pb+dBNeHVIoh+lSPF5Cb
	DaoTpA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xg2tv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:30:38 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9247b059404so6371506d6.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845438; x=1798450238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=At2bJCWFoqytQXW0DYwitCmPkZZUGo933ERtxgnC/jiORjx66GJXIJPfpRbU+nyADe
         RPOYs76GBsHvDwwwXDx8XWiPKxtzTx5zSIalgiypWu3vmwSge10KyC5yIEF7r7pFIMmm
         SexQBeej67+ijF71MivF8JWQLs0Vas/g8SEhGSUixW0KfpSzDb7aAwwzbV5qetjUmYw+
         O9tNG7ioKKpi7waY4hGE/9COpkmkvuY9qaiQtWujKaIVHu1JVld+3M3NlrEPf8WzWnIz
         qDwlQJVZn+kWo3QdN0vsRTLK3Z1m+ziU89AqR8HVXZV6EjHXb5XRnhypBXv0moi35ucq
         9FNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845438; x=1798450238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=FF7al3cQhPY3v0kex2Kv/gqnvDLaQU2GD80fWDtvbe0whBZ1tZ+ronLCUnFqQnUzQz
         zZ0ofKGO4E9aCKNGpM9KXi5JANTdEGEOQn7wkA/tNhyzljIop7WuaKN5ARXaDd7IRCk3
         /FWGaHi9wUqPUd+I7H3wd7XTjRT7fWXOiwlIxV8YBVWCoTGiNVQMZPi/FbWzs3Eq8Y3y
         SJEBL0NMk7SA6O7b8iX3/NKfEbSb/5RMXLT8q3FxHFmW1CFeqBfZVekdw5ekgLR+aMuU
         /uOF3eSnRBS6VqwgasXpkjhxrlINOf5doYiHyCleO2tE75MTpV5Vd9qAOoYKp1lQDNUl
         nUmQ==
X-Forwarded-Encrypted: i=1; AL+hErFYRhfYamIZoNK8rot67+m6Cwx1SfFJjguodSDPBiuPL6/D2uFygQ8j+E17cXWPBlOhOsq6OXMC/T/U@vger.kernel.org
X-Gm-Message-State: AB4q+uHpLaGK7/uHuD4nGvY4g4wKUILwkKln0zhKcfeJKiwlHlzejnPy
	CCANrgUaYHuJHJAIDz8eV1DEg1zYZ0/wQe9aYQq4wGEnkFr0PoAnYSxMR/26lrGWPzqjy6lXVIZ
	Z5K7/zrsARjO5SVjXYgFfO2/4aQ1DOqa+jImwWumti/ezn86t8AxBo2MKYsdgHNdx
X-Gm-Gg: AZFdTZeCYhk0RScjzs6K0cHTUoB/1lP3/21np6o8yL6sk89ySopCTJruo3XFr4yXlU5
	OfpWccM2pM7J/t5QC4JuV99/0Z3cTCWl68nXG+XpbPbQ99Jb9qeNd7LZbqyAo+O1mCcNSwVzYXB
	5LRMfYc6ABdQIYKwqRhlNEqF6203DIddoshn7BjhSZgPznLPWKirVqOVBfAEiwrB98eay7DLlfL
	e/p6PUcbMvEMC2MVY0nMwA7E8PJ2GoSwlgwbEOy3zrPUoKJStNOBEFzRv13ghd28p2Ohlvqb4jP
	cgq+04rHdQ11xgVTjZeWOFPzCnAecve47Nr9Hxks+9R7YnsQJx0l+i1K36k5EyqXLp7xAPnk9wu
	BdQi4MR+hI7kVtwR9eYPe/8gVAYUeyp/1tjiHfr0UPGQ506pyAZ8xOqTMl3cqMHoI7XoFJWAF6t
	k3lSgxnw==
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148600191cf.0.1797845438085;
        Mon, 21 Dec 2026 01:30:38 -0800 (PST)
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148599411cf.0.1797845437401;
        Mon, 21 Dec 2026 01:30:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca64dsm157774266b.15.2026.12.21.01.30.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:30:36 -0800 (PST)
Message-ID: <c0919ae2-934f-4463-b11e-19135b4b2a0f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:30:32 +0100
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
Subject: Re: [PATCH v16 67/70] arm64: dts: qcom: sdm630: add the L2 SAWs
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
 <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b28f1be cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ve0KNXPnF9S20QlUtVcA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: w8F3IszWau-7yKTVfrbzpjhQlSAS5-vo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzNBGIqu8yID6
 bUpmFbTW9L5GBvJ7wSVncqVmO4nuM+qPqom8XSF4JNG8nTAvgr6uA3JbWsyhkoXQiaoZkwSxOrY
 od1cBYiPD4pDYsqF3AWUIOqAsSRncbnJRTYKmuSwuX2Yh03vfluXC3ATRzTt1wvatv6LbKsUEG7
 PXvX3Sb1eupjHduOE2fLTCuF6CfeySCuZKjCP+9mAHE21yVam3yTomphn43I0R7XU3JEA9m4ZQe
 gEy+oGAvgK1j2KF9o4hsAU+g0NmB+DJGzY+80uLD2dcNKz+AS1fJ5ZRU/U/uz7CUN7c7QGL88Cx
 8CBjQpKM0WU0w/k8pbroR+VcKRRzQsXw7Dt9ZhgxXace/wMWBi1hueVQLfmAhqW3xHpEZGZm7TA
 V+wCP2il1FSLUspRceKa8neIWIgmrQk8CNHBhMrr5eROqOt6H9nm+C6jLoJ9fwcUiXZcxuJaWkm
 sL0M5iWgMUTDGisw+Xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXwqJkyBhV23qE
 kI1t0QYuw4IHD/WaEaesngC0gvj6J9Usna43Bz8i5ftYijrfYdr989u5mBKNdW0xvjXuAg+QJ6C
 b572LhPsBS6UDyww9s993LbT0WCBzAI=
X-Proofpoint-GUID: w8F3IszWau-7yKTVfrbzpjhQlSAS5-vo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The OSM drives the cluster voltage through the L2 SAWs, which have to be
> configured for AVS. Without them programmed, the clusters never leave
> 300 MHz once the OSM is enabled.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
