Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812442;
	b=UmvZpls7NAP/wsx9gpo8LpuEyhyN7XRm6ZoLmg2eT56EADcHmOMJmFibliVefmEJwKBb
	 QVN19DTbcKk7WlhAFbUbymtcUSBqgbLPkj0ltZbzfMTyq8UFJ/gNKhbLMVOUd2KmtoGcJ
	 4gPVHdUzKs2FrEWAdAFjEWVyQqce1tr4vHTh+RQpLewABewWh7JuvipwTSE59y/I8GwVc
	 zaLHoALs8a2x6kCPXm5OZBN6XYtVtkLyqewuRuBg26NzPtNdhloQp8sznaDARHgtmJ6jR
	 uVs/oovVxwUSn7l7kkrxSsa63bOS4ldaDv2gp9kk33PJA6C7h9n7EXnGCGhH3JkWA1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
	b=0PRaHtpQTXDSEzNSR1Uv5wwSIic+Xub1H1narr4a+wNxE1aQRcZIHW+XbMa3qW/b5HUT
	 MyEZ9p5iwPVX/7Qz8qT1jgt5Us8INTGPTgnlFVtuAex4S4MJL78wTsocpuZQ41i7f9Vp3
	 Pm/MNRGkUbgQt/OZQU6Im3nDdwXZYj3hiwgkV0nl3q8O65hu9Ywqfn0jFCHfMtze6/iFi
	 wrIvq3sDGJArs53DSb+6M4WGsDMbuVdh94FwH7MQX8zB4YZ00qEJBdo/TE5lIpfJYt8tF
	 2tFsgUu7OmtXnbNZKVwC3sF+swEK1x8ckQUlXjXPHG8coIyd/pBCmI84n4x5v28lOFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a/rBIFJB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C825g3Ag;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA3D606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA3D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a/rBIFJB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C825g3Ag
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AT0Cf1499827
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 10:34:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=; b=a/rBIFJBKMqG2EDL
	4M+uuBHq4tu3RZb8DeDqHR38lSqjG56J/WnN809dJyupTOFJKxhwEemHk3WvjvZY
	Y4HHkMF6clzMCStsEpVJMdV+32X4j7sLiV2izaaSubDIljEHb42wf7nCn84uujJx
	5sv28VxkRCAv5ScYPV2udRQ+4BXlt++tqxAPWXwDhU4QQf/9g1yKXgLUAXoJRgL0
	f4O2JWGlY+h2/W5FaeWElAwNNBFTO+eJsuuWWuxsp9Ia/p3WO89fUOBKQOF6OAkD
	jGaE+V105hCH8F1BEbZDCeRpqM0utwh2N/M8Fbbj5/pOyLQ2A0ZcDE8h0Ix2vtyK
	SX+D8g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1b4ac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:34:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso1526601cf.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812440; x=1797417240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
        b=C825g3Agsx3ISnNVA9GqHHolA65LIsG9HXXVF/Tnc3w9iANwHI664Uw7/qK8Xpz6lD
         BjSYgyU4lbLpP/Gpu/+/zF8E0+9I7+0RXL4fc3DEUHFrsqRzpvkP46ykIb4tzVR7NzeQ
         HM+AcWvDuLD9MnO6wzdIlwc/ShXTNcDOyrxLsbCQpFAehBt98KVLNI2G7w2rkJTGjPAm
         4kU2DeRkyRmcHU0KZOnEtdKfberm5ARELXSqQbZ6dmB6zWH4I7Azpb0udhKURgsm9Miw
         FoYYQgEd/8IGq/smM+YWxs55kkFIIb18i9eo6PyAF4Cr+p2q2wh9b91aEsk+28fAGBRU
         39UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812440; x=1797417240;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
        b=HatH7X5Q9ejtinbDqkC1moAqWGS89RaVbHPZJB67/vI1+eaKrUusuWSjW04ryYw/QN
         0jv86Gh+DD61IaLpvBpzlVZ2rCN0IBpP2Xut1exGeiQ01aYWWwWcg8g8b+DfolJFBcIi
         sNd9OR+3CPQ4BCm1taPYh2oImD9T9efMN1vw8MxUnb/dHktgPZysauctkvKuNHH7MIgx
         JUNiEnmZVJjEjgvxWsXoFQkJzpG86p/Uoed+sF/H6Lno2TtFP/Jr2+Pvzq57o5stKOUK
         0rXejRiAp5gwtkIdoMk5Tj6iGmBQ4fAVDTEjZm6pn3F0olCxxdBMxVKzed63KoQLDkKI
         dmMg==
X-Forwarded-Encrypted: i=1; AL+hErGWaKrYABLMAEnac/l+Sx+/D2uElBPf4CytmAl1tGxNCezk+r0kI+74msO+IwUfo9Gm6qfrwJzu3lX5@vger.kernel.org
X-Gm-Message-State: APuU4Z9gedB6kl0g4XO7XEjDccUnJ+isNkjfDkMDx/KoH5jFXapEdB62
	psIO94z2XJu6SYe1g9KWEMDKKBh/wKgVkAtpKn6AuKcaX4vR0EaZdiMBMx30+WdEduRHQ7S9Q7/
	VdvW8hTL+IY5hqzW6awgP/FlCvuV3eJqm1CzN2E7KZZwmuGfH2+nhS9NMdyXw3DXb
X-Gm-Gg: AZFdTZcXFjPVwq5F9FnhIS75S2Dv0lHqp7NDpBGsM9ZEIofEyUnIwgoP0Rk9AMr+y0J
	89Ulkol2TNaFZwzoXq9hpDG/owqodKikyvwma4GQJSxv5GHE/65RaidVTioXIQrvt6WHNbkb2xD
	UvZLX7tTOyer4TRW7w0Yd4foeFje3nr4ZUcCQzbrKmhWONLWiuGWUHj2fsYawgGfCnn6X6ZPVOt
	yEsqcDFcoeAqlTyemXSjOEdiRge7Zr3UyVvjm5Jpr40pCYr12ganOORKYEF7W5JosdobBiWvYfm
	rX5IwSPezbyYPjCk5pf+qBKHXW5V+IyQu8Y1Bb/m9pvBFybN6T/qpAh8KNKP2fnkLljjUdovfyR
	loXL/e8HMcX5L91Gh9fm3s4MaCirTxmxw9hi7m6h3v4PQq4N7YuqcIpMEbg6IC+mHPRvs1A==
X-Received: by 2002:a05:622a:e48e:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e8505aa32mr9418771cf.3.1796812440231;
        Wed, 09 Dec 2026 02:34:00 -0800 (PST)
X-Received: by 2002:a05:622a:e48e:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e8505aa32mr9418311cf.3.1796812439617;
        Wed, 09 Dec 2026 02:33:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm67444566b.3.2026.12.09.02.33.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:33:58 -0800 (PST)
Message-ID: <90669b75-4c0c-4d00-9791-36ca8d21d798@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:33:56 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8250: make the ADSP remote heap
 no-map
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: IpL25bbOD8VgrcSJf19wrtXM07DE2dWT
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b192e98 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=WgsKx6pSzmChaL6fMIoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfXyeop0wav6TtV
 JxYR8eXLins7K36SLjGsc/U6z4pLB+4weh+M1DshgvqN3BZtBq7W15GpgxZD7h9x5IaMhh/KyPf
 /xJczXBKO8RTFXTGxa/yvUerdrQQNYWxsoRAvaJwxAksKrwh1+aLCl0DYxULOTB9WW1t1i9Wzgh
 f4FjCh3eg9naZBtM8uuGxqIs1m4YIh3JvKq6XH9NllZSeZmOBxIenFtIrZokQlYTonw94NtnCUP
 aBePT0ZY6SR0YTDBEilV0wia5xwaxbFCW/l+sAqImSIiVmKj6AqcJuBBBiS0Ca5sna9gOVDEyfi
 vLESStkxm5989QlalE5SHUPcYkQN5twDjf4KgdfEYbzqAsD/7Lim2BAMLbZRkdeRL7gdK051GV+
 7k1cDRUiSq77kLVlTO0YLjo9ok6bHjDVCc/alcuFIFw34bvuLc8yCFHdyKj4mmmwQoEBfBK2mec
 idoTaAnZigMzy70CCBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX+f/oV5kQtXzl
 9HzDMMUL6IZmh3U4VpBqqfo4ZglBEeoiGCk8nSu/KMoG8FHw5KuAoHaEYAAJ2EkBckBWQ0HhvVa
 cm/RRPAtZaMYgzDxskHKtgRbKmMBUwI=
X-Proofpoint-GUID: IpL25bbOD8VgrcSJf19wrtXM07DE2dWT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038

On 12/8/26 3:30 PM, Vladislav Poplavskiy wrote:
> The ADSP FastRPC remote heap is described as a reusable shared-dma-pool,
> but fastrpc_rpmsg_probe() hands the whole region to the DSP VMs
> (qcom,vmids = LPASS, ADSP_HEAP) with qcom_scm_assign_mem() right at
> probe, without allocating it from the pool first. The CMA pages stay
> available to the page allocator for movable allocations after the
> hypervisor has already revoked HLOS access to them.
> 
> Once memory pressure makes the allocator dip into the pool, the first
> CPU access to such a page (e.g. folio_zero_user() on an anonymous
> fault) stalls the core for good: it stops taking interrupts, including
> pseudo-NMI, and the other cores pile up behind it (RCU stalls, "SMP:
> failed to stop secondary CPUs"). Nothing reaches pstore.
> 
> On a Xiaomi Pad 6 (sm8250) this reproduced in 1-3 minutes with a few
> browser windows open. Bisecting by disabling DT nodes: all DSPs off ->
> stable; ADSP only -> hangs; ADSP with its fastrpc node disabled ->
> stable. With this change the same load ran for 2+ hours, including a
> stress-ng vm/mmap/madvise/fault/futex run at load ~55 with CmaFree
> down to ~2 MiB, without a single hang.
> 
> Make the region no-map so it is carved out of the linear map and never
> reaches the page allocator.
> 
> Fixes: 531ce288b6dd ("arm64: dts: qcom: sm8250: Add memory-region for audio PD")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---

Already fixed by

c5e78d1c30a5 ("arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map")

Konrad

