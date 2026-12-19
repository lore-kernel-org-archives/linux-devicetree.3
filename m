Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679833;
	b=5HZ1MfnP9ybDFxWu8GqLWM0N8v4XTZvy2KWB2kBOgnMiuyZtz++lWVO8ay9eHrspYHbW
	 ZAEvMPoXH3i2u1+wSW7TlWWKBFn1/2G6VSpMUmOUC2KL1MBgL/DhUFTyrtwozCkLoPUi1
	 o6AYqodR9w1nvNC52usvyXYZCRpZNsp4bX3LIIZUzeT5HwfBfE6GcJTSM2nlLQhZtBFFy
	 iwTP8VZNN5nH4pSKUqhqE0dcmCR4UjuZcEuQO9tu92tHrC3Z0wIMRGV17BStChhpBZx3L
	 v/HwAHEeyZLksHcxA9IW91jFfst2MP0dRq6PmLC9t+XTwVv/GXoNtHXjb3sMGEmevKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
	b=ZO3loTQ0QwObQLqZKLuj6xsqo2irfLvigr9FCSErP1aD2QJ5cvpI1a4PFXccDA86nmHX
	 5Ju8YHSgVePUYTM0pPz/OEv9CXWpnEddKSjGdv09nGCFrCFfebKk9i15J9HhdKq7aSj0a
	 FdSCD2dM54XrgQf7i5G2Un4jT2gXu3NdgU5triBzysPP48sUjFvD6ik1J/JWDD4oFv+XU
	 HA8891dhHEFds13fEAaHRES71LVLUQhygA61+DvTUHWr+EQ6oXGzmJOg09Q1B6xFpEuay
	 Rx6NDKB7UFbh5eA+Vt/TOE01Bb3UykmNSylDKq9EgGbWj4snToi80zPqKK1icl2rfDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ih7WOaZT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45B8606A334
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D45B8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ih7WOaZT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tvqg771841
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=; b=LZkq2Eps99vLfWri
	Ik9TUKFVOMCbP7AUSOFkRGDRYpckatHKCDFE6IvExpVnKMe/1FHsf0sqt2zp8AGn
	23SlzDrMgyekN7elfV+aBWx8IaO3Av7pRnBPKxVIVvKd7isQ7X7wxlhWBYT+R4+/
	fk9VcDnUWrRdNrQcjh5UNlcsw+Ht5RA1jh1bkyGTAzVnqvdpC8wB1Qat/v3ceBsW
	zl0TJ+KC5/qYiVdw7UMty80qAY1hcyJyM8gKYUd/D7do6PdGv5IDwU9LAtnCAfxw
	lavFCGWXi53Nsta6FQa130f7nXtHqWkh4m3hWk1hitoT2j4q/ync9g7dkwAQXQ0r
	ZJWdNQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes5t4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b08c7a969so77986485a.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679830; x=1798284630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=Ih7WOaZTDnuLOwNGUe4HbwiH1VKzx24nhfnzg9scHb3/yXhbIi9rBa1XK2USG3OINx
         JHKQVM/ga9eqwhSlp0/b8nk505fyn3i7gpBZhjSUVkMdbTOh/DVjYxvA3rxQB8hoeKOO
         /mI8xMARUIXvzU5YBnMdu67bHjYdNS82CyMUUldo/rcSTItDHdDrS6fYAFN5RtwwhtIa
         I5MbKWkZpyiCxXQ1fzSVS2CIQu0ptIlCPP5YLU0eHdYD21UcPE/6nSnR6xfPU6/HThB9
         Z8eHNJLKuW508nXyarQDdxMDcRSZhC7wFKThI24umxv4Ilm2PeJqvuMYI3YNV3b1OLCe
         3C7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679830; x=1798284630;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=aZyui/chpp3siwsZpu/Giu1xJBco97uMKaTnA98wtSgcVH3Tng0aUNEoM4yUbVoZed
         91bTGvYCucw1gAjKKsPgY3zI0TjyIZKcBqMeI9SLF94MVoXaTT57reYxKMHNFTbXF12D
         hpj1//FF7PgMWuZwG0VCzlcBWHAwB0HCprAuJUxD5vYz1jN/94LmWqp5WTeDaP1McZlQ
         UV8ep1DoKgNH1smNhoAWluF78X2eDs1zufh81Om3yw6WHAMzQ1QTpLhoNLVom7BfWwI1
         3mNn0QpXag65nxV9PKCVtLrQf3vRNWK3Qe/6dfV3efjNW4pcbLHE4bpdVIAQSEwKz6fi
         WIDg==
X-Forwarded-Encrypted: i=1; AL+hErGpQ/nJgnBIeweM81ZbaSH7cs8RaKNRxL8WOLcmo7eJjbyue2IstnuWw0nZfYRu2HTJB5Lk+6FTjEva@vger.kernel.org
X-Gm-Message-State: AB4q+uHm8J0bnLYHszJvYpwG+Y5vdrtS5+uEp8MB8bXDdCcOBEOJBo+/
	750GxCgUNmrx5/e7gju71EpHb/77rNQJSFwR7nTV8RPrAW80ojUr1lT5lsY02DoqqosBVhSRa8Q
	7Si3DHzuNmjUoFAyC8vihazv2rT3QsXpzej6PtQ8PlXIofF6/N6mXRoeaz2jClkdX
X-Gm-Gg: AZFdTZcrgN1EnoKuHZwOPZcgDZju92dXfy8SdLcdmr1l3s6/oHFXmedW/1FUpcFQQ7J
	BeYj5JjLXZlmFwwzwZJBHcFekKsgBIKcf5NOsIg2eTqpi+hQ/fuOAmI8DDjYzCLYhyu7KmrERQU
	Cn+Ns/a8GPW9pKLyhPYmwkLel48fqhu17lEqn3xA9WRnNZ7jhqk9fEDh03rXFMbGBYMrUVSRKzM
	w/iQBQzbNkunq7fN/qOwnbd157Ozie8DRdQKTl85V1+SsqLEignm+o+gwkIKmAjdgvyT8vxNwFe
	/9fdKmIQGiqV/7o805Ho2xa1PNKy8o94Cl2iaG+yTl32lnDGiWNZx7E1enQlqieTZ+jlH4EJ6zk
	PtXItCzyl3Wg3YmnaGEHLav2WVdvju71FmkOrUKY9StltyeO72nexiLxYlyawwWUBSua6wp8++P
	Ra0/MugA==
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280372585a.2.1797679830141;
        Sat, 19 Dec 2026 03:30:30 -0800 (PST)
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280364585a.2.1797679829625;
        Sat, 19 Dec 2026 03:30:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce4434e7acsm344781a12.14.2026.12.19.03.30.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:30:28 -0800 (PST)
Message-ID: <ca42ab2b-dbe9-47e7-8e94-1c0f22e712d4@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:30:20 +0100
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
Subject: Re: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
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
 <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QuQ9ukNcC0XjWAiBaimEfJ0Sa3mAucFE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXzUrePYQmnGsz
 1X/udnP7wqGw1mHqBilqJXjpDcpgaSpmBV1fHwEgadIp4DyoEz5a8Du8SUSuFwzwxmzxEq7Xkr3
 sn7kscszT52bjeVnskCjnI2zwMuqGxZKywnA5/dXu0uXwBEqAJWoejH02vLA9Rsq0EuvxDHmP9B
 wgvCI6z9a6jE3dVtpB1nqbGmS2N9h+hfcxKNMauGCNTxzZROZsc59Sm1sKLOjo2A4Sr89Pq39Jl
 f5BipKIsRX8PxPzaRbrZhAquD2BEHsxe8TDZ9Q4jHk6VFYQjIFHNKhp8tDjycYtu2ixYMHrg/oV
 Q9o9jM491MGsVO36ugYmnc6EB95iuY4p+q4pbNu4NYfWhMATsgBSm02Oat1x88l3PDtO5IvpE7R
 DAVSCEKusNT2clEUAbZDXykDrPwMw4EeLXE40sN63mCjCHl7SP5qEGrfe67tjv1x16aszJsFMMq
 OlMQe1S6+fJRzJwJ8Zg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266ad8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: QuQ9ukNcC0XjWAiBaimEfJ0Sa3mAucFE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX/shhpP+FRiH0
 YHLUi0RD1TqoKVfTTAAWuDkOVpAsiU7xaHnRtVCFFxDYeG8sD3gXFLQ96ndmO258SM1rDXvr6yF
 oGV/rF8ls9RlDYco4Cu1/gkhQFTwnic=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
> fuses its open-loop voltages. Skip reading the quotient when the caller
> gives no cell name for it, so such rails can use
> cpr_populate_fuse_common() without declaring nonexistent nvmem cells.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
