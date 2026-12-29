Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545535;
	b=GFeDNw//8z88YLvPgXfrGahWY32GZrdQwiDRgH0dcoyC06BmO3y+y1Z0FyUdmYu2Re/c
	 ehelQ1GqUYoVKG9m4jdukLk/gJsblAVsWU80RbtEQ4MvvZtc6yfdCQrtpQ+2FDk6fIiFf
	 O2oUCw5ua++pRo8W8a79w5+c2i7BsImECF5mYiv2LCHzZDy/1wF1VIp3koeFVi0vOTmKU
	 TLKmINGDq7Td2+2cw61FvV3ffSfV01sFAdowP14Lt0XDoMyCvki7kKzdNwa6FGYOXdQHu
	 fluAndUeISqYYOy4SOxe/Itz0AeBf/6cjOZlytM/uz4T0slNDjYlrOAUZjNNc0dyyug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=;
	b=BkkC0XMmSBkquNX5Ad/28s2JozrrL7pNgdkB8eorO5LO9S9moATSbcAJzxXglfQ61Uvx
	 2QFnMXEuEjKMYmaR6/GHyV40OGgc65LtOYIzd/PcX6gofW1/4XPL6UMqGW6QzQ3RU7KeP
	 6v5Cuq0gElG41z4XOZv2kbmDapOxFYBv0flwprz9ygdr4EgRBQy85M15b/2mP+bhZyOub
	 JI0Zgua5fepKS+iHwvFFhzXZG96QeK+epkVie/seWlBCcitSMLgMU3I6VcbW1YPQYzWKG
	 KkZeYdBk3fsfp3kxM6YKZr10SgyTygLRTlg6RDKQBrLx/AfGQTpEoxpCpJu4Thr5SMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fF6xp3Y8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Um99SfYi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDB4606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fF6xp3Y8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Um99SfYi
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkr61012389
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=; b=fF6xp3Y8OOm25EHM
	BkEewtT3dNIKxVPaJcvmJ0PZpUkwiz68fDiVmFy+Z89RTjwZN89FYTfQftZa05YY
	GNhxbRzHN126zJatc+c399C7b2zrIOU/UnIw1Evho5wb78XAzdZtb0FjOhD0lfh4
	3i/xL1tPXEHI4bJoX2x3wiHcqrMWdfk4MUEIDsmYNDcTVeU0PQ7romJ1ZyDaCCQn
	U15jY7+m180XuB5i/mP0jURAejoQNb/rLhyKGUT7RY/zi6TF5kCJrb4p8UTsFLA9
	/rXCNuW3TslmlD29X4Vxn280agaeqD82Vmuq4lWMh/vjgFgdU9ZqF/HAXK/lW4+z
	heF9Bg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvqb2dv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:58:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbf7ced1a2so4113999a91.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798545534; x=1799150334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=;
        b=Um99SfYiQGJox54RmSlIpXQKEPGjTCVgUZi5jkWG3yGYyC1uDRRXHhnQhail9PiCYO
         lYHQ6dFjPgOvyZsfoMVGjqaLQO4ppK5/A6ilWugWHXJWIY0VL4LBIoXbQYfMunTRCWJw
         WIYcKw9UTD6cWSlI+gk7vskR7rmv7j2zSRTrdrQcoeqVCYj21a5ZjwQXSA7X/W93sWvZ
         zIKIxSLYha9ndS21JYOhgXJBNSGjKR6PLaeJb2lvcv3ULsAvA8CNbJM6ArQMDmw7uBt2
         o7Ns6UMYhTNV2OCTtWn8x/yShyMr0RHGUh7TJmwDY+yfUePIX/UjZwrbGinSVBvUsZmt
         4V4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545534; x=1799150334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=;
        b=Yw7TgOdnSe9syxCW6KZS2w+vbGvL6cc05t8NuyC4EQwcBsN4EtInQQms3Iy4hktwni
         cxbC64ciDQ/WhfZio/+b1ftRyValNqQ3i+RDETcnYZGlE+KgVElvxP9INH3X0vJGbV2A
         R5DKAahm4gSHRdGvjQvkuHGnUGzTlZmdWseGTxAQAQDy8svBHGtQNNnJNjQuj3S205Ju
         GDOY4S4CLkmVOT5mt5IT3hLLNE/t9UAn4XFeGU7j9g6G9aoFE/39MuCUxJFRyCWAfpM4
         Sy2X7RBr34nfBfTQUmG/2AQbbSuhl4VGexClzu19PGU2ELhG/vBGwxDZzJ4gDUvnwbQp
         80sw==
X-Forwarded-Encrypted: i=1; AL+hErFDQEzaDGDgOqig8B0MNT+UdNJrX9Ldksy5W48j/Kg4zMqQJIZg8TEYQpb9GipL8vs+nckaXaRr+/Qy@vger.kernel.org
X-Gm-Message-State: AB4q+uFY/BsRTlpdWDDltDAxiCGvaXiuW3IKYGx3ooG6JxmqmP7Mpfgg
	KXmfPVyR4H/S9LDJ1uJCP9LMBqBjHmcaVdS1AcHNgJsdrS2C7v0CE/XfkAMfbuDd46LjU/+CeMp
	95Cx87QcCErEC+ht7dtM6FlTyNY7R7rQRmV12CuzR046TZq5edzbMosMD8S+SNb81
X-Gm-Gg: AZFdTZeWj/lxbYcaE5GRx/O44cYGh3oFb9y+JnQ3KGJzBA8pfA1DCczSLb7Fx4wPAfo
	BgjEIT5eUVbqR9RB3Z61d3NzRE3rWqRpbb6dm3PeUi4eI+IOXmwWBXN7ABrXw1oilBI5We3YNws
	cIkZ9JyyKrBd/bFbEWrXKNv9Fz3hMGoPvzAHjwd8Jn+ojaGi/hjXpGLEDS3EMoMZe3CN8biqpMb
	rmlkVDRzxgUbCf3Pq/7PFJFqmp2NkKueUNP/Gjz06Lw7rIvWbzi+s7amZN+F/XfMHNJzR/+2yeK
	vjlFzgNsCs8uy0yoY8YOryUaufVF3XWIfty9el8tI/Y0NK4FAi8NgXvNam1BjfHUw7yznXyZuKy
	zqzYzo32HA+R0Y/yNs3LRgSCEJWXs4ShUHTp6qUOkHtkoCMzbA3JnMsBuaJdx4p+OHPtkw3m4bw
	5OFaUGXZmmMCyEyQ==
X-Received: by 2002:a17:90b:2fc6:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3bbbb7bd990mr17894045a91.53.1798545533909;
        Tue, 29 Dec 2026 03:58:53 -0800 (PST)
X-Received: by 2002:a17:90b:2fc6:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3bbbb7bd990mr17894009a91.53.1798545533191;
        Tue, 29 Dec 2026 03:58:53 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm26819156a91.0.2026.12.29.03.58.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 03:58:52 -0800 (PST)
Message-ID: <6eb1e703-a7b1-44ff-8104-b26683b48f91@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:58:45 +0800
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
Subject: Re: [PATCH 05/14] cpufreq: qcom-cpufreq-hw: enable boost by default
To: dmitry.baryshkov@oss.qualcomm.com,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Vivek Aknurwar
 <vivek.aknurwar@oss.qualcomm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-5-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-5-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfX2cekT8bXKbM+
 BP7mTc0iL35OqASz93Btan1OeHpvoxYU1eyB9CtOF6UubOaxkK0j4lZRmdEzhww3J+CVB1foFTh
 Iue7R4uzZ5HzkIvvvTMx5faudCEWETr2mT/1AAl/8JI8i8YRlIlsXvB6Bz+J2ImIiqGA6buVoay
 pgMIbZZAm84cAcTII7nI9AMGIYciRFLk3QE+lbF2wK7NMmXPEZfsyk3XZ2YJjSYCmYVJ2puQ/0G
 pcJEWJVNlz+wxoo6A4Mtq0RwqPNKMuv+zr11hcfbux2nh9b49fdyAf5HU8v0DqzGSXcw1ZxH3op
 kXawyEeygP+e3I9hPIlYZyX8xL7Qe1zy/+6N/Xh5u7l2LJNkJDVtD+FuUxYAapg6ecrjWfSD7kR
 llH38+Xw+6GHVTMBDgW+l/5Etu55CvB83n9Q2iIueiwTTADkULBMpN1gZ72/ORHLTphvUHK1y2S
 KJFXnbs3SdQY11CVXKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfX+BgRQA6D/DTA
 hy67k2qRD3tYSnRcK5z5TPBnaiPGXS8xkoJYgY4ksLjSXiN6Tw+eyMg5ZvVO3tRYGAxLPzhAM3y
 E3lJGnd5K6toJKy47syETQZ2ckEub6A=
X-Proofpoint-ORIG-GUID: _n4X0pGovK1ORnyiPkKBtDa_irPzmcf2
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b33a07e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3SZOUasH5E6K1PHLwdYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: _n4X0pGovK1ORnyiPkKBtDa_irPzmcf2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290047

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> 
> The boost frequencies listed in the LUT stay unused unless userspace
> enables boost. On Qualcomm SDM845 this limits CPUs 4-7 to 2649.6 MHz
> instead of 2803.2 MHz, and on SM8450 and SM8550 it limits CPU7 to 2841.6
> and 2956.8 MHz instead of 2995.2 and 3187.2 MHz. The hardware itself
> enforces the conditions of these frequencies and falls back to a normal
> frequency when they don't hold.
> 
> Other cpufreq drivers for hardware that manages its boost frequencies
> this way already start with boost enabled: cppc_cpufreq enables it
> unconditionally, while acpi-cpufreq, amd-pstate and intel_pstate enable
> it whenever the firmware leaves turbo enabled.
> 
> Enable boost by default.

AFAIK, this should depend on [1], otherwise boost can't be turned off
once enabled by default, and on [2], otherwise schedutil still tops out
at the highest non-boost frequency.

[1] 
https://lore.kernel.org/all/20261228105047.1053918-1-ananthu.cv@oss.qualcomm.com/

[2] 
https://lore.kernel.org/all/20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com/

> 
> Signed-off-by: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 03079d213cd0..9a4781afbbc7 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -658,6 +658,7 @@ static struct cpufreq_driver cpufreq_qcom_hw_driver = {
>   	.name		= "qcom-cpufreq-hw",
>   	.ready		= qcom_cpufreq_ready,
>   	.set_boost	= cpufreq_boost_set_sw,
> +	.boost_enabled	= true,
>   };
>   
>   static unsigned long qcom_cpufreq_hw_recalc_rate(struct clk_hw *hw, unsigned long parent_rate)
> 


-- 
Thx and BRs,
Zhongqiu Han
