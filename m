Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799579;
	b=sEcH2T02piIwRW5/kMekil4OnE4T51enE8yfc7aJruZpuv+Wi1bVfq/iVjCc0iIQWGbp
	 fmupq5uxBAjh4Q5QcqiD8yL5vBpbtCY8CqDFVutzLAZlOFmRXL59oLNa7p3+SXtrf6Taz
	 KelNwEfxu258rSQajpvQYzJ2pCUZzHOgFD9/B3cv4QNpjF9yuBwmHEdZHe+sjAP3bShP6
	 m2P1wC+593H1+MJM3LcTjBW2oNg06UAPI7wzZKFm3ZMPZleH1GNNzAUYgMEBW7x0gOwqR
	 rlarFsDqaP51MENty4JeW9ZWwIWr+qLCDCMH8AwV4VyzqAyrNTEe128broFM+Qpehpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799579;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
	b=JWm2b93+E50nzxNBjzjiZS8vVx3aMPYGwJejJV5pOOCQHmdbixgUfJcuWHmSg3V91DS1
	 W7NRvZzWajH8r71Z5nGFZpC0oXSJTQN6kKEUJZEMYdx5uUqO9EMQ4CpN25DQ2qCT0aSnP
	 5zVzcgR+2AXXe0MHdC5qpTJMuqGQzqyVevaJV5YBPv6Tf9ue6hMW6p0JyItUKo8WsnQMN
	 fUA8HR2CD1yzsqwu9Z/hRrnYCkog2mQxSmUmEU+D6r7l6w252gSa2PNns4zcXgbJ+K18P
	 6djsHjy+HeRmgx5RVstDqdN6uUhqYGLas9BNQG1iDJFgp3RSWdn/A6QEEpYk/ePUvNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpNFJOsk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQ06edyp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF56E606A339
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF56E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpNFJOsk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQ06edyp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94N28Q3868102
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 06:59:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z+9fVhB51eyHI9BqN1m8f/z8
	TkS9wOGmOqDpTaISC9g=; b=ZpNFJOskouh6p3cLgSoS+PEP56ksc+ITUMh/dqBS
	sarx2dcr9hbKJLsAXDqWriQcwy2+qLtqCPACss81OHqDKASwQbXUc6Pz9iDv77lg
	GDgDquQ/ACTBMU31BoBMroJrC3FuLyfV0W5qS/PmF8VtrXUwfEbe7DF6BB5HaKDK
	tBaJXYbRpUWOMN7Glk6ZS/ptl+oUnbOYNh30+wX3W55Z1lMO0aZmu6ue2QaM3PXY
	kBdvx5T1jV7TtONmAVg5mqUK8nEAPdLx+IITUVpEVDyzdOQXKAFM25mY3q+8DbuA
	LPkh3oo9YAeUQJ+2ALPK3Z8ldaIEdESCfIl2xdq5xNIPgg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1aad8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:59:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f3fd180b58so6576365ad.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 22:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799576; x=1797404376; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
        b=UQ06edypTVCYeS+VwuTuztVedcllG9lLzSMAOPXdRSUcVsI9sWLM0vP+t9Ve+BBIVe
         mm94sL+AMKw7DS3LbPL3URUnuk3btdRpJQyHM4D3D+RLVqcIbqDfDScJL8eS0Z4LfSWo
         pBHfqnCxDja8941YbRxtC/rLJFXoum92y4LrKYY6QBeM9TRZVjK2PisPAugDe7RoMv8G
         5y6Uu3F+VgNXc9cDPVvzm5og8bzXJfkFl5k8NwBYOBYa24OJc5PP8Bq8Zv08P8LGIBUQ
         P8MDPp981gxwBL6Yl5kIFQbSnj/E+onxV/aYVZr8aX1Cm0jJrq8JWGufxBjYSc9JgPVd
         K5gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799576; x=1797404376;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
        b=rCRo7AgAtgLZLIzPh7IJvxZgkewt2X6edhu2pEbVIyzuyoQIP23x/TKDMRlk4ozZ1b
         nRjqwQPfKDrOic6fTGx7dtnDZdvPuQoPrhB6Ci93/tOI5HSnAwSH7k2BWS/tfszFHNwu
         4kt5Saa++lydNwTay0wSlmCUFJDPFvs8c6auyGD2fdAqMymnAuA9pGn0ZbN1PzqDLJkU
         uEFjN4BlHHfaW2TMvZQY3l/KC9GW2Mco9Z4t/KtfsF6mAl6vg+5M0lGqYob+6UO6iTA2
         BiCGmHx5+3kjB2/FpktaOL/VsZ6zz+qUE42EO1w5a6tyAkvvV6sShC75KBmWX7KyDOL9
         2RUw==
X-Forwarded-Encrypted: i=1; AL+hErE1cCQAW1aXAiArLMapTUQufqlrSVkHUcTJ85xwnWzw3/FqqJNRjX6yzhihABrrvkTHjHoXcaZ7MliQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHxre8auiS3ZjcSMGD8df3M7A3pfgSxRccty8SFfXTz9PVc90nz
	IGGjX1kd5B52691xQWrrrlLpdUdneIb5DhHgi5ZVEOqiDxXaiVrBZSyP7su3d/Y+4VtgzBkRqf2
	8Knz6tteN6/ZVNJMazjjjBGM3OaY2gH4npGviWUpjAPwOMYo76xpjTEsIcPdwxjXi
X-Gm-Gg: AZFdTZc1jHRiOknTPyP/3jNK0TnMEmtf4rEVrgLC2XxhYotdsVKlrL70eOV4UrEXtMK
	KCIAVNuK9dV7I9LhTVwM9TBfEqC/DoGx+eXMAmDF129tc4jM0goCXEBliac5TNDdl+YQHlWuA2Y
	5Db+5J9r2BEbb8Q9sF8mGpxFpQj7sKK0JUf9KWziEy0OZjdWXoFtNXd822Yq5NjyuzL1CP5n2zJ
	6mtpNoDT6sgrkfOAuC7LP7+2VZ3rVPYTBZqOPkgo+8jWkaFz50IkJsW2SA0H5RNY63/QHybQFgY
	Fjr/N+oFhCK1VL8HSux01tkFhCPMZiDIC7vcqBxFHY06MZtkrVH3YRtdn5Yk4Le0jxNiiSorEeJ
	0QxvZW9d4a65Auh+sLMwOclHeP5JGNAZ+XU3H6gR++KwFC/RPQbipykAwUomWxwYBPqzLZnK9vf
	zhbqLCYodJxy5KUw==
X-Received: by 2002:a17:903:3c05:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f42c54b1b0mr18685835ad.60.1796799576501;
        Tue, 08 Dec 2026 22:59:36 -0800 (PST)
X-Received: by 2002:a17:903:3c05:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f42c54b1b0mr18685725ad.60.1796799576063;
        Tue, 08 Dec 2026 22:59:36 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5eb2sm9287265ad.23.2026.12.08.22.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:59:35 -0800 (PST)
Date: Wed, 9 Dec 2026 14:59:27 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
Message-ID: <axj8Tzw0zqHSzPX6@QCOM-aGQu4IUr3Y>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
 <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
 <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
 <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: jkFT7tfAXgx4hEipS64gWfGBfSYM5Ays
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18fc59 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=_6UmqAuYYrxgAQ3xH3IA:9 a=CjuIK1q_8ugA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX7Vk7y8lP4/sx
 Oo4RXK8F/jQYnmYqraGEnqfPV+FllhCjRBAjIwYsqrjEtQe7nRbrrDRYD6cPOdZXpcn++M+wxjn
 GEcYQYnNgpb0dKEt+vLcAuS5QMujnQGFN7MgnqXrmBaEYibmFYJwG721mieIUG/FP7jhEArtzwX
 P6dBOqOHa8kZfNM1dVC48SptCNLzctbcvi1ncMcefcQMk12OCv5nHgB26x2g9suQDz4TvoM0Sz6
 etoW90yGe8ymCa02j+Ls6goLefY0lCsD3MnEeT93ogKvF5glDaspvIiiKEnQ88LU0kd9bcRI2kJ
 yDDJFoyMm7HEUT9oM/LJUPF7QsM+7Q60WWaX6ByWLUdGtRhJD2HBC3GI7+kMZyJ3TLrNlO9r1ZW
 IV2EasPWSzglt3CVxX5yomncDRunZSbVqLZO2FOrr8Vog+NMpQi365JkZI9k0wDg+7GF/fJ2mVz
 MkcGzZJmAyAiAkEz0iw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX4Je/H1kC1g6O
 pEhpc+kgoxgIa/RPKelZDi2nDFM55VHOFA31Ian3GsULJIzl/kPerhJigt1C0kMuSPzhQ9WG/29
 +etkt8W2Szf/2Ric0B5TabVUW9hUkZQ=
X-Proofpoint-GUID: jkFT7tfAXgx4hEipS64gWfGBfSYM5Ays
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024

On Wed, Dec 09, 2026 at 07:48:25AM +0100, Krzysztof Kozlowski wrote:
> On 09/12/2026 05:44, Taniya Das wrote:
> > Are you trying with the latest build combinations? The policy is
> > updated on the latest builds, so please give it a try.
> > 
> 
> 
> This was reported as of next, so it is latest build, unless you meant
> patches merged after that next release?

Taniya sent me a private message saying that I need to move to the latest
Meta build, and it helped. So there is firmware counterpart change
needed.

Shawn
