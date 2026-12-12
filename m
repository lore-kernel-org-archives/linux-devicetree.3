Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117497;
	b=5GDcU/XHggQ/mi7mvytafQG3bEX1xYZ9Y8Hzdl5+5FAQwqvI8PzLLD/UqS6eZ795K5L3
	 CMrWNrXFHAenTm64FLXrzKQVbJGUuWtPUkenPHO/vDDV+r3aj3Jsup0Kje9JP3Ab2gkek
	 hBy5kpBgRIzCYdslIf/JYAwJwL+GrmPTrdZtkZGCl2APfppfKuk9/1R8azztbYeWGNOMP
	 3/Gww/C5FyNuUuF9sfFyh0ZJjat8ArUMNy8P1L05pF85bLjIEMJKRhmSIImnKsJhxPh7W
	 PrQYCTv7gZn4LUeUQ0UphuSdOBJhJY2OPkKq0XSMGmk+KCsdCvIE1Blsr1GNSELKgRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=;
	b=R+DT6X4TSdfYZqOyMd4iGtF3LoKjXTp0SHzPcuxgt6tRgoNfJABDpmJWnanbwLI80qGK
	 ZHyoYRvIvtNW6gVYKtRiKkeapk1T9H4dTay7KBKQGJXkm2sc08T+KM8sw86iyQmr2pNao
	 1w+OIv4hSuiu4DweuG+6EJMXUJ5dQMbs+IGt4UOZmdqZoWRyAVCVG4VpR5wXOBybmFep2
	 3BcOt7X1dJuWleCzgdAHXnRYiTFB3FUiEGG1L+vINlVU96/FfvtzaHTVzqqmr/V62kM4h
	 pKDBj/2TJBT897167QLQilMEl00nhOnyV1M4C5hHFgcfhMOPfjTuuHgjBtdxnprHO3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M68Tu8aD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0sCrgsy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0E9606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M68Tu8aD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0sCrgsy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIb6Dg072655
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=; b=M68Tu8aDTZuFrOXj
	ffE6t6ushEJjhm+S9rJePe2xdkDovOqW2GGZWBjWjApc4mZDU7TbYb25LFmmdGk8
	Gpd+4nEi1wMEPR6HzuGtidkIgEeh//BlmLvNaaZfsTiGJRx8gRvgXLVuhbKsvbHw
	WCjYvCdb3ppPnG63qTTGdnSiRSDCl1mW6NqGkrJiPtutejZE3e7CIpRp+LULn7SX
	TdG+IgKRCSxTApZJhQdsOrn8+DvrDp9xUBZc1LpsvZR6cy4X+jf3GrdYipMpQjBb
	JEPHrq4PqHsZIb7hEmr9/NpszkWoHEyeRyH2plUGBsru5lGrDWkFgc2zoZRQrT+8
	kKYGYA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksm3y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:15 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55effa881b1so1354591cf.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117495; x=1797722295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=;
        b=h0sCrgsyBj1+a82US/XqjedV7UM0fLWIRdyWH+cjZlo+V3f4uFu4OUpCAIYZ0etlar
         nubv+oVxNQWpwEIQSZTCuzEn/Ogmactr4+XFUPHgMc3KFVkXULp1wCdOawVzFrNG5YUQ
         OQKoZDqUl8cb/4vTzvzemj8nLu71z+VvFV5crZbDSgVwAhaWtwd0QfpaNdH9dbW55++U
         dCC+Ql+33VINuwOpz76YxJONlyNrIQ7HOhKzMgk24jXxl3L3wmHd9ejVwM0B/Kl7pHKh
         66mSdpnUQiLGrEwDZvZZaXC6Ii7W0sEQLuefixNN0leWM0eQaq4iRyVx9UVXSC+ile1c
         EC1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117495; x=1797722295;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=;
        b=vKJzQv9kzdAk2KjUPEEMVlg9oo8hcMvZlge5WKABA8DdNWX1BvwmJYNCiSm2b9OgN2
         LVU6PYndW10cNQvweqTTUTY3h+xymsM5RsJe0IQknvX64+IFbCSTIh/mTKpP68dyt8KT
         WM3SSQpsjHPpX5vPJ8CQnuJe27Mo/7+uDQPv7AQyO4t9oIMEqrsVC56mD4P7WUBil7wa
         Zi1VJMOSWsjgu4kmEvh77Ss7CZc3aaFiApbPd+sKYtW+BWTVrdzQ3eoM3AcBDkUjGGDw
         JVPo3lnDispnwHR6MuD9k3eSpe6mseMUtNw9dGiPwetw+UWtMBpbQoJUJZmEcld35rCj
         +JxA==
X-Forwarded-Encrypted: i=1; AL+hErEfK0Fhc2O8sbMQsuUSRWOYW6H4g/lj6GXo5QMAIvR5VGKLNngkc763Y2An5Qtyj5E+ylWz+6YjipMT@vger.kernel.org
X-Gm-Message-State: APuU4Z9Dj/4ZqTuf2bpqAsrksJFrOpdbL0BUdIOS3DANT6PhJeCWGknU
	09A15qP93ZbFlHLBQZa0Xd5Ebz21C2R9SAKe85jCeDGuDQxZGjUOfKD029S5hR72V9di9ZmSYGE
	rt2pGyayQJ5O/dYYafbHIaM4cik1zKoXf/fLwcy5aB+ces4VGTQgxowHkJe4q6lHp
X-Gm-Gg: AZFdTZe89N6pC54ktz4Ldvb9cvcoE+1E6r6TJlZ9bCeAfdhsaNPxv4ebhTfiGC00ugZ
	wTVUF2O3ytOca4GNJqwBVzIGZuEtQr0w+42dEeVy2Z/+tXjh2ARYeoN8Lf46+G11oMOAyWsVB10
	zHAqot2mjjZxdH427acVCF2RHXw1iGT5mt6iFrfwOHBCkgLiPcOzwDFLNgdIaYBJFvVXQ79lTK7
	atvIE3mQ4LId1JkRFrO5/uNpz7Y/gtRoHSCmRuBSacN8XMAFgqh5Ec4gPwyyPdw6d1PKrinTvYQ
	aIUgAHuPYjKVGfa6Prwrd1znUI6sgwsD8O9Eqe1Vhfzg18iHbSPKNfd7Xlo6oSjGkh13hEPys11
	aOlVfozTeLC3rzxBCjyo+lqdy7kPIAnWAqSZfDogDOMa6OSleHJodDZzlmeuqI1i1zhu0TZWYv0
	JHjkJ2Lfg0jJDyL19+TNufELiIq5j2TtoFnvf1idcKL+X+RCEr1zhjM6fpu9KPtw==
X-Received: by 2002:a05:622a:1654:b0:55e:af3a:ff55 with SMTP id d75a77b69052e-55eaf3b0393mr37183691cf.48.1797117494937;
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
X-Received: by 2002:a05:622a:1654:b0:55e:af3a:ff55 with SMTP id d75a77b69052e-55eaf3b0393mr37183061cf.48.1797117494373;
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Michael McAllister <me@michaelmcallister.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Adam Skladowski <a39.skl@gmail.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Fix SM6115 MDSS register access during runtime resume
Date: Sun, 13 Dec 2026 01:17:39 +0200
Message-ID: <179711279330.3092400.11797639017104903812.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
References: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX7ZfKaUAYSLqT
 LO7pUsaD8vGbMFSlPKN0X0Db9Cc6Ddeaerl9/1gBvxdCeLwuyhxfNQlKrV/qd6OUO0z531UPhIa
 XdXqQR1UzHc8nDdXT+9kl6V3VwahQEs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX89Kbwaxpyl3f
 8LdkMjVF4jALPedjI2QN/APOnvJM8Bs5a+fbKAqt80q0Gr9O2aybjksVT39bOlaQYbMdFprH4x/
 5AuPuXCMuahFZptveWK1CbNQePFkgOWv9nomJPuuYqWBp5SyQ+Z1opigp4Rly738jb4vM+q1u74
 2a4gr5EThZraGskzEzqOGuPk9UgeveoZyi0njZQZvxjpwFxO+pZVnP5yuHRJsP5DVFOfcDjYlVj
 JSamKKH+ox7omcMu66obxUD1360YecqCGy2r1vCHKaLNAdVa+qF3X7VFxmpaTL6pAuvzfYuBmTX
 y/zMxV7VWlwbUlLyqGsEEfVzxGjzvd7jpRvRTZ11UAOEg94xe4sw/15wug5D4ao8sxguvqJxiAY
 pz7mrOhCJ2SJHvnJ+mq+KkIAMPYTBHQSoKa4a0svcNEP+XPRgI9Mcqbe9JTAOkoDBKumPO+BT9u
 0tjbOS+m7eUgi2Zj9jQ==
X-Proofpoint-GUID: MzG6tZV6SpdCcSVBsFKcujENkeO1sHun
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd637 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=JL3phV6UH6-srSLrAPYA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: MzG6tZV6SpdCcSVBsFKcujENkeO1sHun
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Mon, 26 Oct 2026 21:46:23 +0000, Michael McAllister wrote:
> This fixes garbled compressed scanout on my device (Moto G10, SM4250)
> after display power cycling. MDSS needs the DISPCC AHB clock before the
> DPU child resumes, so this adds it to the binding and shared SM6115 clock
> list. I tested this on 7.2.9 and power-cycled the display 20 times.
> 
> Changes in v2:
> - Remove blank lines between commit trailers.
> - Add the received review tags.
> 
> [...]

Applied to msm-next, thanks!

[1/2] dt-bindings: display: msm: sm6115-mdss: Add missing AHB clock
      https://gitlab.freedesktop.org/lumag/msm/-/commit/10b1f0f5d121

Best regards,
-- 
With best wishes
Dmitry


