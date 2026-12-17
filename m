Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516921;
	b=Afu/VbIgq0EI6F/4ZRmkWfGPmIJpXk4/fOl3S0RteSh0/w+A9jyMd9JUMxGEOuse9Yqj
	 jmfrHzQwjD09tQ+W6BecEoFbcK6Vvuk+p1yviRUPoSRFGWsC+w73VnFnOTtT2tzvpkfBB
	 ANcxvyUE7lDY4R2JLeHc9njDElnSiUnGX4k+YBM4aedEElgNNEMSzkbSw6vXyVTwXBviZ
	 cYrtIKLPoFOOGJ8r1pp+oVU2MacMY9FSfWxvJPYgzKD8VWiMYzVz8Qru52egkr4wePPKC
	 Yme5tTLnGkIV5qgTya5D6yX+00xccZAG2ktxp0+C4J/PCNe3lV9UHl4tIYoaFHNZ0Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AS/ERbe/gPVHQ7ueFxZ9iMa8sPlQuaVmUlVeturbphU=;
	b=2765JkNT0Ao5GyZOzKDb666OBiGzGGejKpDYxt3LHU+RyR1Cl0gHLxqr5YhMlVgGu4dZ
	 AEJJM1+nhMKz9aANbKhuUKwZU0ehfoyUW+h6hXDiXyhFlPKyXmq681BJCM1VlTbN6SBgm
	 rlI3AmHjIKImxOsLkHK5X7UX1oXAqLYTA6XWHv0CWnzVq+nZiR215zzjLLUNfI/Bzc3oR
	 MfufrfQ3tc9J8LCn8E7+MU6AxO7RAUKmhatSAI5e1yTk/nKoXh5votQ16nFxyWPPpoD4n
	 gPwPZ99i5xFhB2QkxT1dAE2uOowzeAghw1C8XJl9CNhboJVubjzk2Gdt62Ki+0oFNlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Y9WKIw/+";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZImFEuto;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C920A606A32D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C920A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9WKIw/+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZImFEuto
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQaFA1937747
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:15:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AS/ERbe/gPVHQ7ueFxZ9iMa8
	sPlQuaVmUlVeturbphU=; b=Y9WKIw/+f2abEuziMsIjCWzBdsiLbuO42phquK/4
	QPmicmdeBJwiBcvT/QyhX0VxNpfFDRe+RQy3Bl0z8ptpJxtRjlazcf5zqJG82yCm
	YUn5WeqlrcZcGT3eF8513g4BveS5NeWflPEKvhcxwBhAMhFId6MxgiDIHkg3nj0g
	TPPQ7rX/MnbGrGuQlD55xoTl1LTRV/aBvGiPcCCg/wqA75bw/Dqr1PlZ+5IZCNHX
	2OHpwlWWouSlDqIxKHAPB8lI8dpMxy7Nd2kdPdJWY+tRjyyCZe9qjrfkpSePnwmK
	qCLisQouQnWK9bxVOgqmBnAuB7LED5DEl3CU9yjTxBoZww==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsyke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:15:19 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2cba05824so483507137.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797516919; x=1798121719; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AS/ERbe/gPVHQ7ueFxZ9iMa8sPlQuaVmUlVeturbphU=;
        b=ZImFEutoWxn5MzQCojxpxaTKTDeu3drIDut8fUwe/0di6q4KaAAOGbug6zSYeMAZjr
         6l4eWHKambDLY/r+fS+TdB3WQHia+7H1wTn+lGssFOJr2Zjpcwd4X8V6quPMdaHrdCgD
         6BeargIHFpNh7iuKq9GvmLckhev26bjBy40dsbkyoMhgT7wgk5ZB0DLtWHgEfChektXl
         MJueWD9j8CkUOktkJeh0KgK99NtZowOoUPE2Afju5MhTUPd359W1yiG2ZzzgzH0mApa/
         9/e7IaHVtzuSMNGny9RWmt4jUt/Hr+PgLQyR84ngKsIt6fu0/H4XEyk0bLqMZdYQJYaB
         Mntg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516919; x=1798121719;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AS/ERbe/gPVHQ7ueFxZ9iMa8sPlQuaVmUlVeturbphU=;
        b=IbkgqR/Xc1UhMKZSjrtOKMtvzwFQrVfpbBo/oSs1oTqpRhKxUtDo1PDuon1xvzf4KY
         6F0aJHwEqz8Ay/YDPuBsblma1sGgbC6u8sjTvbEP38SKp13mgN4676UOIWR5RYiKYOa6
         Lq3l5BgVa5FXPqbE8wmI+CqHXPUaCRVQQ8uodqTPHLc5wUMclQghZpxt0Nf693JEXIoA
         DcvnuoDp6eIeJlNunAaEhx/GTpmxLLqr5pMrEd6yi9lOxPiDvqgFSVLPxcqeP5qVpVPF
         7zC0R42T6btVIZMBrgwRvAvSIKa2r6WZtPrXXCGwvSPVXXhLo2fPmpSGe/mxm+FHCJQk
         VuEQ==
X-Forwarded-Encrypted: i=1; AL+hErGGcyZA67HZrwWR+Wsg7xZmcIgM06IbhBjUsEqfZxygBJ+kgfho6gTv6wngaFeuK2+rRrGcdYogpHAj@vger.kernel.org
X-Gm-Message-State: AB4q+uHjTGR2XHp/Yal3bldyTQ/QHsOIB7wJeZVHyn9CmCY8ZylEJuQ4
	/6/KT6m1GrzT6txG45/VDByzDgeHm/5ouk+ftbn5JS6+sCR/K0UWw4lL/AoV9rNTAGDZfQB4WY0
	GVXjskuuLic2jHA96Qi7pyTJ13sl5FXKKi0PgIkyDfO6zHIjod8TP0GSyBFqD8I6L
X-Gm-Gg: AZFdTZf7OnU1FNlFtWmGZLtviJ/RHaVb5FS7MdSfSRnO8xHV7XtxuaBbbVK+VESynZ3
	Qw44X5dLnkTvqy2Q1CjsK1pPBezNaCQV0XAh1CNv5U9e4TnTBvgs4cvTzYTa+b8hg7dnTFJerY4
	crZkLZAi+nxiDqI+qUDVA3eiAEZ+bhS0NSnq0XboSYDFUhpjOEAMQ8S/DtrKCfpmZs/jwFOaL9L
	O5lyAkdvD3fj2TFnBA2439xip4RJkTCtR5nNC8W8ALTUlz+GAGtFfaeb3RqHAehY728dw1a6o+q
	rO4oWoESkq766LHiWVflmfk+FlBrIKt7dMObD0QzPqIWO/nGYgcSQXtGig6Vw+22Frnl4UwO70w
	dNjABvdegTmF0g2sk4BB5gS9t783oBJmgN0OMUnhox0nvEt554nWj8q2YRf8IeBgCmwWzN9OXBX
	Hy
X-Received: by 2002:a05:6102:512c:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7dd6becee52mr800127137.2.1797516918945;
        Thu, 17 Dec 2026 06:15:18 -0800 (PST)
X-Received: by 2002:a05:6102:512c:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7dd6becee52mr800061137.2.1797516918343;
        Thu, 17 Dec 2026 06:15:18 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm252101135e9.12.2026.12.17.06.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:15:17 -0800 (PST)
Date: Thu, 17 Dec 2026 16:15:16 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom:
 sdm845-db845c-navigation-mezzanine: add the OV7251 camera
Message-ID: <x3rau5zp4prdvc6ufnivz33z2ssvqlk6rjhln4ctutjt2cerx7@3v4qvn4zrj33>
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
 <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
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
In-Reply-To: <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23ee77 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=chkT-VEGrY4_2G-LCu4A:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: JONY5PiNJ2YM7VRY56JzxZ0wkqNPQ3QQ
X-Proofpoint-GUID: JONY5PiNJ2YM7VRY56JzxZ0wkqNPQ3QQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfXxUkKOpV8i92b
 vouDaxipBYDYKGUctToVPynQBTgOnXWGm3cUWBjDf+R9CvhoWC2GhBHSoGLk9jxdgFCyv65MRAJ
 MP/K3/9yZWCmsVFVZ5WMe8mpZJIK8xz6Bi7d/5qs+1/oTh9Uf65O1j4P6QicRjBL0nLssIIMvXH
 dFIugdM/SPhoLv+2E4/xBDpXsuXePSMLpvOLf6xXWkItXcfGgpsnTaGGSXb00b5CguwA/geqLig
 6VgG8h75vrZW/WBk9YkC6Z0fnp0jZSc8b3Bcopn98daPFzs3+Oy1cmSa5LzsWYDUlBvWjMicQe5
 JLeme8z4UIm83EqOgdgKLJEUbFcxGc2tOhuAVI1bBEgHb/6avU68j8dgnO2Dh8M+TLBF+bFlu5X
 el91r1rNjLqXtLvDIxNexZX/wi6XaxpcpzhxsFErHwS/5N7z8E9hV7+aN0wvJ/y3xcDS9l1i52c
 ck+LQ54Tum8rxYCLRMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfXwPhDla8keuvU
 fgWzG2fCFTzWzbIPAbVjUu2gUoWeSzC/Nz2NFWado04Qte2ae4R2QRqTxLb9aOb51OUeQ8hzpN2
 miFPG4Ww4A9RgKCpcqzSfVxIa4xZ43w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170056

On 26-12-15 16:01:19, Dmitry Baryshkov wrote:
> The navigation mezzanine on Qualcomm RB3 has an OV7251 tracking camera,
> connected to CCI I2C bus 1 and to CSIPHY3 with a single data lane.
> Commit 80b47f14d543 ("arm64: dts: qcom:
> sdm845-db845c-navigation-mezzanine: remove disabled ov7251 camera") has
> dropped the description for the camera because it wasn't complete (it
> lacked CSIPHY connection).
> 
> Describe the camera and its link to CSIPHY3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

With Konrad's comment addressed, this looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
