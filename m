Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210449;
	b=YRM7+jWKzrEm5efS2jV+dsMa9fqhUCBN3rSWnEFrhdDvUmgVK0FcLnmk26GFAn4courM
	 JnrZv+df0te2xKE/hq4Cf3mnIQAncvFUC0JD6MJ9VmNLSJLs3lA9SLXYZJoEhTYJHQ1ef
	 yJMr3lL3E6UuAGVz1gFQ53n0f+m6VZmBmOcIbKFxRedEG6Pn2sKmm7M7yYjnlL2KDIvLW
	 6KFYb9kiwIZwlefah8QL0LyzChYw9PzdGu9pdIUvqH2AhWagz1zcbrNswTIKUVZtBsNts
	 5mMzW4ylRQJRUE/zoyHx1UR+YByz7sgY2Q+cM8VsePzf/Tjs/aR4bsIqBncG7s8qwAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
	b=QmJU6YTye3IJEhAj3fTRFwCQcJFItNPDYppe624L0/1Y7VdvZMe8QaQFIkiAIoTk0Yd1
	 v3pXH5MHzmLY52spAi0VrCsvWt+CPdced/6cM9tVnUu+1Pm3OQ71o5D1HPntadiorKdrU
	 6W3g/utDCK3kP4AIqGCeFWKIRm6AjkVIXaKXEe3SHGzPIXIKpWloopmp65LAI7Ba9asvv
	 /A2E3P4X3o7SYtt6/2z4aIPfm1mRNnPFdmgYdw5V5V3jbA29ssKd9kYUEwfm7hlTlnLCT
	 ypooduIrIAmqkyjZ/wHIdyMlvJmI2znxjvXwUM7RbHF2JjS9Jx7KNyeJ5Bf/7JnX/Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWs5mKmg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSfD2CHO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7171606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7171606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWs5mKmg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSfD2CHO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGKo3829938
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:20:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=; b=NWs5mKmgH6xlgZCt
	XJ6LWF57kEgl5E/cQXW8d0yPwm1XQ6I8MCOUtiyw1RjbblWVwSmbFmuE3nTIvQKK
	+wW+H0vfzYZRrVu9dMJXnKPS3pWwzj6RwFc7C3Un82yIvzFOiXRnCslp2jx83mgu
	M1cXFabrUYxRe0APNKfEoP8INbzrBH61r7MByqL+y0ZKqsEF3sLnu6fSpSYXQfZ0
	Vhrj/IY2xKhbPv+cz6fa8X2Z1Fba1CzQMH/WY84P5CBlo9hlr5yKxj1UrcDqg3cR
	7aY9K3YQjfwgTgni3D/rFLw0J9+XZa9qiyc7TD+cxkrhToOJA0LzlFbChXlSZ/Tu
	J+yGrA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9k8s6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:20:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94965dfec53so128323885a.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210447; x=1796815247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
        b=NSfD2CHOKV5xJo7t99Pkjzk2z71G6Ns9AhQhZ/IBWx5y1dSym4VZ0kBHpm1hLqUtyY
         YDBIrv3xJVW9458TpnoTocP8SKzUAd+6RLfuNQsaGv5dsJcRrkElUX+YWL0dF6Rvd1Ih
         5JoqR8WMw+gHtKrS+k21b3zY442QlocU2hfrvL/GW995IFE1M+4Gvg8RcnwR5tz1PqnU
         qem0Vsv/3n6UqwU5t50lGj2OHjw1pU0mhKeA6N0ygFsJVw1ZOlGavh6DtaHEQlxYLFVh
         7IJUggsfeo6sniMslGf69Tuyo+AvYtreTAUzqgyn8pJBj/Fa6DgwbyXSd5ExSFbWxDvu
         rC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210447; x=1796815247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
        b=bgmjnjDTVwUBvCUNpRaFoEW+1vYvyyoBoDzj4I0/4b+3aOd9HTuhNocNCaR+ofcbB5
         WQhc7vRTOmD8fVm74bWvrCjy+5YCJvuR+CSRWvoM2BioTQqMyOdS6BDPVe8awP1xXKqc
         r05TmABBlE2gqb7jogWjq5otBcc43t5hCLAhfxgkRDQPHMpFA+GM3hM+72qSU1XEXRwm
         /tIGuwq/7nkVfAre64P5lZxCPfk2ngbc1tqbzg8mGbcGkeG54xpi0CvKq+hW38M3sdNE
         TMEiVMiWJ9M+n0VpfqhyHr1TusBqXLfup5UHYdyC3aZivxeXqJbCgOvurn7CPxxTyJis
         69WA==
X-Forwarded-Encrypted: i=1; AL+hErGS2E6ComvfvYV36EPiyeI1sX1GgIvlcXfccBqHJW9imE60IfTy+edFCYIWJ7s5vYwIgCj36quCWCd3@vger.kernel.org
X-Gm-Message-State: APuU4Z+lTIReeKkC+1PG/9ivrFb4bkdvRUZQUbqvGyWQRAAQDSFAD1Af
	rm4Tr9DrpAVrwFCHOfvS/J5NbIPsj4DPYQbknx2lxlkcuGx+03g0S1TCc2LnW3WtxDT5Mbynv6u
	cqQtz1fJYHhqJgcfS/PJhpWlMFEt0QHFSYBx0JT/udKwK8/EajT+YLat2Mzea7fbu
X-Gm-Gg: AZFdTZcjoQb7C0nQL+p6aqo1jpcLSrrEcNs97rF+RGC7FjYUcHPhUTpys9c6597pvXe
	oKN+7atfs/EmikuAkZdyclrzvj4I+qcU8Saubp5L6BMrsKTyZI8JfAt05ABZLMS/Cwm+YDUxskN
	sU/2v3m0r84leycnO8VCJkNqNESuMFl+7gPDNlxlESWFOYCqqhZ1oGi8qGQI3ePX8Np6Jb3KRH/
	5u2I/ZHrRBuOxwYJ+ErohMEZkU0f6R3R+2RE6PE7cP6aiuOTtb1fL92+eG+qEjZoAGDGtUm0b4F
	ZsFekOG2U0Y0ykeD3iTJcJsMBFe1fjV4FtgPRMNRCIfQpzDxTHfYpmB2Dx5bDzD1OFsxNqHdrTC
	rFER9Zgq3uFxSpVas05fbC+mfiXcMF2wB7b81PK6kPtcQ+VkDKMb+pNJD97XIrOX5RbSxKQ==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7297702885a.4.1796210446972;
        Wed, 02 Dec 2026 03:20:46 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7297694785a.4.1796210446279;
        Wed, 02 Dec 2026 03:20:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm16270024a12.1.2026.12.02.03.20.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:20:45 -0800 (PST)
Message-ID: <ace21a2a-df5a-4158-b962-9f39fab8aa4f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:20:41 +0100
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
Subject: Re: [PATCH v2 1/3] scsi: ufs: ufs-qcom: Add specified gear support
 for multi gear scaling
To: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Ziqi Chen <ziqi.chen@oss.qualcomm.com>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
 <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: wehXH_0ZDlAMDLX-fTAuy0Gi46pgmwEB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX96Hrdp4P7TXE
 clboJAugBOcm/fjezfZjP9rjOMLlAGZeROnCkhWNmhR9iS2e+E+hnHN0Wry0kL7kfXE8gB/dOsb
 r78mA8i34+gORDeUSmPfklRlRhz9VE8=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fff0f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=XYNQBLmXZCThkMBn6D8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: wehXH_0ZDlAMDLX-fTAuy0Gi46pgmwEB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfXzHyvXtDJuaox
 /M7x9zKc10uAnrrReOwnQowc96HYu+MElfNIapj6QiyqzE7NJJNMoUEIhJVp1B1t+n5+rb+90HM
 I5ZmgyIONrzhKufTrF+Z8FbvNQmKTAGou5/9uXV8oLy0ENB08EFH6vhsNQ8fuophJkwT6U636pm
 bpUaNkzLf8AB1iO6YTFc4eZkjnQh/I1kf8qEmVU3bwwcGS/LozacS0fLDZFjR8KfjxNH0dselwL
 X+cNPUpdc2nuguj9lP3wmHW1dWdIoTWyZiaDVe0AyEvtH1l7xvUqAyVfGiLiFxuQqZXjFTEheb5
 HjTOLXs5UGqkqb1gLJX5sZhqC5ZZ65HEtzJFrswr6g0U2OnV2mnA1om47Etfn8iQ6i0MWDXulD1
 eV1VpyJ9+MmP6X0SukrWv1J5GVo/m/+R76bv+JopWJNRhoyrkweoyG0cggOEwZzy90O4xYOidGg
 qlXqWCSe7bLje0nyzrg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020044

On 12/2/26 9:14 AM, Giri Prasad Goriparthi wrote:
> The UFS clock frequency and gear speed do not necessarily have a strict
> one-to-one correspondence on all platforms. Introduce a device tree
> based configuration interface that allows specifying the HS gear
> speed for each supported operating frequency via the "opp-level"
> property in the OPP table. When this property is not configured, the
> driver falls back to the default frequency-to-gear mapping table.
> 
> Signed-off-by: Ziqi Chen <ziqi.chen@oss.qualcomm.com>
> Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
> Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
> ---
>  drivers/ufs/host/ufs-qcom.c | 24 ++++++++++++++++++++++--
>  1 file changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c2..cc6380ebb145 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -2506,7 +2506,7 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
>  	bool found = false;
>  
>  	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
> -	if (IS_ERR(opp)) {
> +	if (IS_ERR_OR_NULL(opp)) {
>  		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
>  		return 0;
>  	}
> @@ -2535,12 +2535,32 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
>  
>  static u32 ufs_qcom_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
>  {
> -	u32 gear = UFS_HS_DONT_CHANGE;
>  	unsigned long unipro_freq;
> +	struct dev_pm_opp *opp;
> +	u32 gear = UFS_HS_DONT_CHANGE;

nite: spurious reshuffling

Konrad
