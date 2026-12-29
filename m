Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535908;
	b=EFo++JQs/7I8ZS98MjdjP1eD4esinx2vUzLKj/jzkvJ6JbSQlByEqVzUkMmg1ZDpL8g/
	 bjUU2zt4+1uPDsnA38GGwh5MoxoYkg4RyHKiR9/++OcvNejWCZtqpwVBpHK0ud/OEjCHl
	 xaEdndn7BWZeLARf61v0Z5NZsJTwBVFxduqwdLGWhFCH8zqw+Yze9ww8WHc3WqFcoyRAF
	 vzpYXzwu5lyyI/pxmkp2nMe/1fs59ZCHne9AhhHru+wFXNVmc2QWHXZ47pIYOXMEmQEzP
	 Bv89eOSeh71hmt1HC461B26jy1GLIUPuuhwWgWMP7gqOyT3jGoGEXVCNkYArxTvJTjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=;
	b=qDC6BuzDBWdjTB6+7ym3r3LFjI6qhJOBwsvzUyCEkawbToftTnvwFC2Op29hoPHOz42P
	 VCdjbRlsktwljtne5qL/iIrPxrq4cuXCc+F5AfAjRLL3rFH2kEvIWlOX5R5/eOQC9evJX
	 58LsMJLLuMXImZlVki3fIYgKcp8dmj12ECLji8JpHEQIGL0pL7MeYR7LpuZ/nH5Ab26NH
	 taBedrRHFG4ELuX5s6lXeueNQ0jXFZVPqpePyhR7HWufeemu34oDhgnNfd5YKJACypSHC
	 e0+bSmnSUft2HxTtckYMYxElGQI1ndK5LxSD3UDtaKWf0DIQ3IckOzkeuJ9WsM0hrsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovh3MWRd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZDcZO19;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD0F606A69D
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD0F606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovh3MWRd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZDcZO19
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kZsx2668246
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=; b=ovh3MWRdPXgmsW6U
	IctcE9o0n4b4kMnChXWLGfQMFV+v5OFVA6gb4llRtFaV5D7kLnbHyVG2KHbqRu/g
	8ggwPTGKz5Sul/uNGBHP8HK6W5gPBQMfQvU4GRhaSw2A3FRJ95jHTSViro+tkBzA
	DKKAkNJq1nZZV53h96gUSJ7rjQk9MT0KddcELZ24Mf72FlQThJ1JaJ2+xmNoMmxu
	XlWtSGVFT7xlQU6JeVDBQggn2EW6S2t7jR9WAeeE0/qMfD6zunKZ34u9E/30WDNy
	6wjmhnpLx1vy5RtazTwP2830iKx5tAiD9pv7QkRnWAnxL0L+nf9vxIcDtey8o08w
	TNClhg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7jbka-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:18:25 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso4956973a91.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 01:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798535905; x=1799140705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=;
        b=bZDcZO19nHv1hBHkug/GzaKWy0jFYqKM2uAU0G2VMNjycIi0Cv4sYjGXJDitc0S6xu
         +zyIRCdd/nrQ4idnoAB1Eh3qauhUi7fjtfOA5HeG8JBJrbx/iQCc6fEmGfw1QsXNyRbA
         lkbovmfluvP2SPtQaW8POzVapyvCzXTXh0ZgWP84zStvaxMTW5z0XCZtu/Bl0jpfKVMR
         kd5HTRB5ESDoGeJkUnaluKM2cCzbwKNxg7igmH6abc1wJD3FXLwyxvQA4ORHV7tMRjsg
         +/vIIaF3hFrwuKa1RiZYnLEoHM9vlDl5Z3nxHbhHaInHb3Agq8f32PBI/yISWVkeKYw4
         TrUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535905; x=1799140705;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=;
        b=YJenGnKmH4Y60Es/9ceQ9d+oWfZMwBNBo8Kr0juQpXqcbwlX3zljHveTJIUrwceeJy
         UjoYy1slP+LE5EgLEPtAnrkhjipnp5qw5SJq//ro4Qbgv9GXMC0VeZAo3Qc/L54tonza
         jHoVy2o1PnqUtjqeOvlfrQGeutwiPmf+9MWioXWKL7K8KOl5PVaP5AYk2aVE3qzrlDqs
         NNfxX84Qqwptps8ww2VFNyAUkBcLryprkgHPt8uY1O41ALaMoNgTSxfMnVx2Kwltk6Sz
         L0bhrcc5xLNV6FtrAOg5cp7pTjRhoOHtO5PFTJjAQWjpeWSz+B78R//54otlHyCy9O+y
         PvRA==
X-Forwarded-Encrypted: i=1; AL+hErFWesUYgrylr2RosZmmGPZfkZpsXwUDXgg56iv2bFn8UYUYUk5XnmcutxE/+T8A4doI9ufRvSuBGJH6@vger.kernel.org
X-Gm-Message-State: AB4q+uHbp26j/aHVQT1yyq+MEKVS57TNCX5BV9yJUE7NPCbc/WngY/i8
	OY3FAJeWFkrYSucZcBL6j5yuHdGarm4PG7eA95GB3Iek3utadv4UxVDNNlbE8aHwe3kDI5FtKLe
	6EP9EtrThb68/UprYyrxrkkMFcywOSu1zvNeXdpkZoy91Bu1Wj0xvUWxPR6m0AHTX
X-Gm-Gg: AZFdTZc+PEtYo+GS45+P2gLg3VcD5beFAwqQggpMftcdWNFYzvNDYeoXYi/REvzixmt
	hkq87AaDJP9EpsqgoiPw9SiiyDxQ60jNZDKkgFDKJMAcTAixMSaEYAuFER806LfZ69kOgEw2BEG
	tHT9sMbVINurbVMF5x1u0O4MBvdLS8jEH2bi2Uaz2Ws9evKmHnuIdp9bAJKusTIvSVSrtApt2Cf
	EWyUsc1pYr1CQfncejDuX4TP5Agq2edMThq4LXVVhm5b/OPav0P3rYUt8NuqyvabdImUIUbkPqx
	lAP/G6rnjqkdBSmLPdUiEAf3K7CMjtklnwvpMTn6LB207q+XH3kj+mmyPDBd698nUhlqrtcWvR2
	XFXaoWOPXs+A/GmS84ibRaJOiHrgxpfdgVfa1W5fCIiIb/LSBphbJ0lmIzH7NYKIafE1WD77YbC
	dUPoaV02epP6eenw==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr19215799a91.8.1798535904706;
        Tue, 29 Dec 2026 01:18:24 -0800 (PST)
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr19215780a91.8.1798535904152;
        Tue, 29 Dec 2026 01:18:24 -0800 (PST)
Received: from [192.168.0.10] ([183.83.136.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm47079670a91.1.2026.12.29.01.18.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:18:23 -0800 (PST)
Message-ID: <f524c20d-424a-4cea-b622-417b7a7fbf66@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 14:48:14 +0530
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
Subject: Re: [PATCH RFC v2 0/6] Add support to display QTEE/OPTEE secure logs
 on Qualcomm platforms
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX0tUIK+XS+v/k
 FuCxE1SyXwMyE9+5xJ1WUNQZPBaOAdI5g4n3M6TxI9Z8j5qJ1TWt6FGpKOK+d28PiOvOIDIM1Ni
 3qR0+xdLPh63MHEngi4TIxQrUHDxoBQ=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b337ae1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=5MaM5hWw0NzqqmtQ3QwGTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=TAlGfWt_m2boPYDmJNEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: W257u8VbuOzqpBrUyUf95J_tAAzvqnY1
X-Proofpoint-GUID: W257u8VbuOzqpBrUyUf95J_tAAzvqnY1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX2bXgnuokNkuz
 hVdt6gGEm0i9oWLKY2HotPzmARD9xBzqMboZna1UeWjpLI96MYa3iQiB8mCfAoCi51y7jSSM8f/
 xSE73YI3gSxhtRiqO4b+04fAt4vqRwPHXDwwkeQCnbSh08OkbjiAOb8eZu9/5GB/Yyfp5NXuXvL
 Bmpg44LvFIZ48DV9s4GW5xIi9HtIuBXVuZNjYfl7G6SIFQVYUke+liO1R0gmN3mO2/7oixq2tbd
 DZ3MA5DMWLZF0KwW7Mn/H1W9hpAcQYNlPZUCL/hpcVvt7CpMmNpj6z1sEDg4rC/vpIm6fnw0HZt
 bSgFGgkMSLq6mTK5GxItrOItpzjqqpnry0Qgig62nWoD43fAwpzmyHpKfpy6kwwbYX/GgsbxxCP
 R9Z29akgIPS+Zxes9auVmvAi128lUeHv3KJTp3LKF2QzawO11QrSw95Jo6N8+gvldOyRbKrlOCX
 pQxMytnRORYVGfnOPOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290036

On 29-12-2026 12:37, Kuldeep Singh wrote:
> Hi,
> 
> Qualcomm secure firmware maintains diagnostic logs for TrustZone and
> QSEE applications, which are useful for investigating secure firmware
> and application failures.
> 
> This RFC adds support for collecting plaintext TZ and QSEE logs
> through the Linux tracing infrastructure.
> 
> The two log sources use different mechanisms:
> 
> - TZ diagnostic logs reside in a firmware-owned buffer whose physical
>   address is published through IMEM. The buffer size is described in
>   Device Tree.
> 
> - Legacy QSEE logs use an HLOS-allocated DMA-coherent buffer registered
>   with secure firmware through SCM. The buffer is retained while
>   firmware may access it.
> 
> The driver checks whether plaintext logging is permitted and
> periodically collects available log data while tracing is enabled.  It
> tracks independent consumer positions, handles ring-buffer wraparound
> and overwrites, and preserves partial lines across collection intervals.
> 
> Complete log lines are emitted through the common trace event
> qcom_secure_log:qcom_log, with the source identified as TZ or QSEE.
> 
> Future work:
> ------------
> 
> - QCOMTEE CSecureLog: Explore support for the separate CSecureLog
>   IDL interface using QCOMTEE memory objects and SMCInvoke rather
>   than the legacy SCM registration mechanism.
> 
> - Firmware notifications: Explore event-driven log collection to
>   avoid periodic polling when firmware provides suitable notification
>   support.
> 
> - FF-A support: Investigate FF-A-based memory sharing and
>   notifications on platforms where the required firmware
>   capabilities are available.
> 
> These are not implemented in this RFC and would be considered
> separately based on firmware capabilities.
> 
> Tested on kaanapali-mtp, sm8750-mtp and glymur-crd.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

I've gone through all sashiko comments and it's not design change so
ready to fix them in next rev but before that looking for final
alignment on the approach and will fix sashiko feedback later at once.

-- 
Regards
Kuldeep

