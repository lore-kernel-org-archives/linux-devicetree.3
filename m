Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587353;
	b=u6VLCjlbf3d597yJ96CxJa9j4s8GDoIdjPviDmKjHgHJcOjyB5Ln9v3+khnt4Muc6xl2
	 9kgJmkiZyxxAlLcs/6IsE4Dc82o1GAqKKMau+QmT0OMoc25dF+J88v0raaW35RgGc1XM2
	 WDO47AcpResJfb0ILoXYUss6yy2uOyxIhL40JU1y8fOCGYduTG9bRuZioOT+hpwifyKRu
	 0yQ553T3psa3c6tXmZTbAxHgKK3VOpo6oeiChgIX1BLZKAXaJuyuD623rKK4l73Nckbt2
	 t9cpZmw2BtF8Gr7V/SpJfLsQDVmReG4zxhdETPoRMwio3zXHOGKzdG7XfIaiDGtBuPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=;
	b=S+EVXnHq8gic5QaW31RU06n938mDfb/+RVW1PpNVRpyskYgv9TxBnur8DjCKwvWRtci1
	 s0GVYQhtB7NCmsYsQDZszave9odUiF/6LOETpmf5BooPrOWrIw1FKGroqe8qcTPi7i5DH
	 Qe8Evi3hR66ZY4J/XG7luMD/we5EmI8Lf1HtUs1LweuKvXptHD55OpMdxl6Aueq4KDnxN
	 lkxyKtM2KuEKFkWG4iqtMjsgYdE3keFhod9IG+B9OqHN+dtFcGBphlbmxuoaP99v1C10U
	 LmNlanbt0XpNnxXsMcbvto55cL+xRR6NRzrgQqHmhT1/J+IsD2RSoolp3PA/xC/hxKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuV3AoQT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SK/sAiM7";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E8F606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E8F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuV3AoQT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SK/sAiM7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QFNk3126538
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:49:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=; b=fuV3AoQTNj6uj8sL
	tV/sJTspgTl/+R62BARcShwC8CNY33NwJy/SVpMJd0V0GHTPB4cTlcnpOkMP4iYQ
	BqRvqRf+zP+w9o6zdyfy3aq7x4Gs2cWYMmHl9+tzNGTFj4CLoKGmvzK6i6SRnFw2
	lZEagbTeu0Ps21Se/dsdeiaObeT3m32uhwy2oil6dRmJyF2Hm1KjhowoCznVB/j7
	L3rpqwh2bYPgedRf70K3CWZz1PjSHdSPgBusqar/ZIAheTbYMebLfX+0gEw2ubC5
	1hceS64TtlWJC/7+ilhlr9pVLEwtONsa6XfdEr4/cVRoyOfwKIEZn0u32+xbQpx/
	W1H33Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8t18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:49:11 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94fd8fa45aeso22230585a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587350; x=1798192150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=;
        b=SK/sAiM7BrHr+dFDg2Ej+bzKH4JruNhjWj9Wr6A9U6Y5gh7hVfOUlNuYY6vtgr+p+a
         j7ZB5Vg597HoKCUuK56A3IEsbNmPnbjhnq5yl0cKjlP2i7+5pTV497OST9kEHBQZiFCE
         eZM0mL3Y/ljPrhvdVu86Tl9djnsMCI1NYu38KdNmpZKPNQ0QR/Kvkj2jACbYjTpiumGZ
         FoNnKW7T25GRP2bM3AGEnXYTTXhsKXUf/PsAGH9rV+y0rbQd+a77WJXVn1kz9tXz84lM
         8moPDG/y5Tp5cFAgTsOzrIkD+N+laLcwVP54EIQIVV3SzGdvEbNOPGp5y8OSI1Fne//9
         Up+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587350; x=1798192150;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=;
        b=rlr4G2yH4afxYphov9s5PN1OCp0jmi+BqZ+ng7ZIF9bQgHSY7Ra9g0yLQHoN6aoKod
         4ZFsKki9dAl2fx8GiMGXd4IVfNMjgU6Jmw9C3kuz+H2ts9H1kOl1lH7UJaoFjVntYams
         dZNsoIT2gYDs74Tiu+oIxhZibqj1sWeDdA22o9jd2j4rZpXGEx70YIWBplns4uFk7hqn
         KwlxxSWyRJnON3ZmWt7QH1YkAeCcLiuLo1vIbiWS7aTJw1zCuhCZHps/d244S0sfAWjq
         DTicLaPnQm/g3jaw3LbpP2inlL/f6yyYmLvypzGyaKEq4gL+RAeS+GGio1M8ir+aXXHl
         UbcQ==
X-Forwarded-Encrypted: i=1; AL+hErFpxx8YK6/2a74i7QvLREDdOQQKh6vs1RjteI8U96NXTlFywjz2T5r+dP291LZaNtVgsB5jFcRpzwHK@vger.kernel.org
X-Gm-Message-State: AB4q+uHJB5QPtlEpfc8YiPooBBIiW345jzUFhBSgbAHZOx2mrlFHtTut
	emDXgAXXbiWRSQxBaU/cmnkzM1wx4/28w60Vz2sp4xhd+JewFWcisDgXd4TxKmEHdhWqbGMyJ8T
	8y+W9ZP2ODIsDMwY+Epk7ytk9Vqg5M19zkFEDRRqxYFkO54tq/2Pa8Dy/B93mFP7rSVofU1so
X-Gm-Gg: AZFdTZdXT24q0HNWsDLIxHCs+h8ZkEkAdAdpyTcrdSAJyBIUgDbCAlyeLCeTPuxdbbs
	2Va/hgbXattVFfewumniuyEZxwSZMZU5b5qqAHkgoKk91Yf4RnXT7K5gPk5wkez2CBmsS5thTK5
	rRdgGr5EESo12cR30W9tHhVq5zkJrpDvDKoObhIT+R5BVsG+YaC1OT/+491oyY3L4thsvyFMnG1
	IKx0PSErNFK32dIAdNzQTLZK3ajRenA2ik89cm0KoFn6oFXS7Zy3X01oCxpuBqXc9A1Nmm0ZlIP
	XJvlg2ezEzASetGYhB2J84VwfDHIeRwDJdX5T8VlHtDvV1kPIyW/LcAStNoi6gGNPsJiCZ3Qt4L
	4vRWRozNqRLZCuGyb9Bg39Bs35XXyBlhu6ZB0QOixGCc2hM2uQQ4TXpld+kxdV1FAgdQmutYyAB
	Uy3M3EHA==
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr944932885a.5.1797587350498;
        Fri, 18 Dec 2026 01:49:10 -0800 (PST)
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr944929885a.5.1797587350039;
        Fri, 18 Dec 2026 01:49:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b2868esm3764717a12.16.2026.12.18.01.49.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:49:08 -0800 (PST)
Message-ID: <83ec447c-245c-4363-9e6b-7e7aa10fad44@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:05 +0100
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
Subject: Re: [PATCH v3] arm64: dts: qcom: Add hamoa-10core dtsi with fused-off
 cores removed
To: Dale Whinham <daleyo@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Jizhou Tong <fqwqf@fqwqf.xyz>,
        Haipeng Lin <jimmie.lin@gmail.com>
References: <20261218-sp11-x1p-10core-v3-1-35f3aa6214db@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sp11-x1p-10core-v3-1-35f3aa6214db@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX8N1jgmIz2H/O
 3iQ4TMGzjC0hYq7v3MvI6OFCowiJK+tKaogykoHEYOR/SidcJ6qbkgaQ6sHPzFcj0+TP8CtuZNx
 hf8dcesqIEbRGdZQRxD3Os0oUz526VqaCgUpdqTEYE1BoR7p04nnE6xEryADWlMutZFg8y4Lm2d
 C5pBAEawxhMjieMEZv3tjEB4O5C7wuZTY/1gWv0/mb833B7tSw4Orerys5LfA/nW1zq0SfNka0x
 CrUff2lgEptr/6boRDBeKG/w2W8pNTDmgmO7cNi1LUSUO2AAdHc0W0pF++EfiYbRawoQBPLPWBf
 KaJ3xNLETdu1p7Fx3tKVd4Rz1eFByQh6SwvOp6ekgcXNUko/eJgvRb/ZNjC37tff97ryX9c1Svr
 Apk4bMiERqQpxI4KnfUNM9ylGL9nbpwyC/ndYUYtzceFcHAF4Dq+YZRRoJ2FsS32F9S7MbU3pZT
 x9+4QQgujiKg5wXCwtg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b250197 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=zfNuECduAAAA:8 a=EUspDBNiAAAA:8 a=gb-UoNAcxnwCWigwZT8A:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=EUuLU4E-60pLtsqvbPQD:22
X-Proofpoint-ORIG-GUID: 2Kfn85CDTqV2wT3pdhoJw-s6N5Y7NZbA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX350cWZdcXVPO
 nyKZ+RVxQCqMlrVMy3u7x/j/yUqBoxTRTx3HBIyIGWJcihMfjA/n8G3y0PQRZUeD5k2+xvoxsI7
 nPGLXyym+6A1NYE4KV6uetK0GkAoxcI=
X-Proofpoint-GUID: 2Kfn85CDTqV2wT3pdhoJw-s6N5Y7NZbA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180038

On 12/18/26 1:54 AM, Dale Whinham wrote:
> The 10-core hamoa binnings (e.g. X1P64100) have the last core of
> clusters 1 and 2 (MPIDR 0x10300 and 0x20300) fused off. The Surface
> Pro 11 LCD MADT marks these two GICC entries as disabled, and booting
> them via PSCI fails:
> 
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)
> 
> They also show up in the cpufreq policies' related_cpus.
> 
> Add a hamoa-10core.dtsi on top of hamoa.dtsi that drops cpu7, cpu11,
> their idle power domains and their cpu-map entries, and use it for the
> Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
> can be deleted by reference.
> 
> Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (LCD, X1P-64-100)
> Tested-by: Jizhou Tong <fqwqf@fqwqf.xyz> # Romulus13 X Plus, EL2
> Signed-off-by: Dale Whinham <daleyo@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
