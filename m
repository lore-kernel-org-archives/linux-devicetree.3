Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833248;
	b=hLZ0zkWtOpPcDuZ7dG5V+6qHcu3lJ5wi4cBx+zZqKb7X23xb5wshDUL5y6m0XlDM/wFF
	 /SQPJTUHgH9d8wQdpue067KmAJpCggwVxfaGD1kUtydodtH2/RrTNzTWBBhEx/gX7vf0H
	 OD5VybVyKM6FZGyXbzangKSaf48f1qPS4SXViPKQOdYxDIz1ll9vmN8RjnFrXGOXDI+ru
	 ko6FwgKEtYNiSf8/Eo772AXk02s400tTWaiEim/trJuezAvxYz8r2aFfwwwQNrYEHCE6F
	 Dh/rj3Ox4fWS6xsfmmKKoMRanpJ+31cmyUumJRCFxGBwzbcp8rYuh7kwOKyH4MWOx4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vyIShNP0e75BHsEAWDwncpjZXE5s3/Mdh1yv8/ENuQE=;
	b=3DTCRpGUnyQXmvP8wKCuQxyzSZZ/Dbd9ZURMjz5pGF/AgGnCTcdNEBUiZELePB0Uabvy
	 nooV+t/sCadc9iJkS1f3mlHfVCMxeA1anINXRKFXQh0QF51c8CJDfLwYtiu5ejI9JJiua
	 5BEkwfANdkS+qwqFm9x+A7+mp/JmEN3u4smfPNznsG3Mc5sUhPsKkJDIhxsyRZ6pHWZgQ
	 xkBdNA5fgyjeyGL+0yhSWT6Bi74pSnhUavJ3ajHtkBsoIJxb7qzR34CZyYeAjvpzmRS/g
	 Yhf8qxFQ73d7Sjlne7f5bPbP8QnXkQGRdUou0FTnRGdG61Y1NjkiEFy9J2aIrynVTWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DY5/4+UI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="g6rMW4G/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBFC606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBFC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DY5/4+UI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g6rMW4G/
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FsRUU1137032
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 16:20:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vyIShNP0e75BHsEAWDwncpjZXE5s3/Mdh1yv8/ENuQE=; b=DY5/4+UIF55j/hK9
	aAA7eQ6Ma23NfLG/QpCXqgmPYDsYtf/a+QR+CKRMhmwSk3OYhj8YbiScn+vGRUyf
	BqK95ki6o6+NulcBAmWXxymVQ6XHiIytu0V4Ir8M4O4IaB0nmxqYSyeB5VnWaP80
	cBs9yNz839PlRxICbm0ZnBpZjE8d1HwJ1RIGYAYE5p31s9xA+7rvrqlELYyWt5qM
	TMAEd2oyiqE2xlCMcWAC7JxXk57QZJufivE8NJN/xUVzwt36zitiuMRYMTAsLJY/
	FAbFPpHzm22zjLc6ddBsNKMG4MNpBoFJnKnuZL0Qpa03xxkS9rHIdSat7CBRF81E
	/aR+fw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr8fqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 16:20:47 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f04ab90a90so78048e0c.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833246; x=1797438046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vyIShNP0e75BHsEAWDwncpjZXE5s3/Mdh1yv8/ENuQE=;
        b=g6rMW4G/BYXeb+DPBa5DB6QSEfoInqD7KOKvgV6L4LPkCqaq9dS4S5Bg/tuvQLQS5H
         /BpWj5rfCss40o//3WvKs+EYAqapq3dcYQ/vHhNx8mHoFI+x+R3YxlQ0i5vzZ1b1osLk
         d1Z4d48rEbqorY2brAWrYRVgS0j/J77KR9KGgkuoSIvGUJf1TLrzqgtsGqID2fApaRw+
         NWnYiQSZsajXcBI9hmuZKi+14tmohHj7wWdCoz+qX/vJQmm5gzx9OndW5U2zYZ7pQRjC
         v2oGMZb4TiFsHZVlKNYqWivQkxi6e3y9ah0MHTn7doRnYbut7Uch0WzIzwy5NpgIelHA
         bTfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833246; x=1797438046;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vyIShNP0e75BHsEAWDwncpjZXE5s3/Mdh1yv8/ENuQE=;
        b=zZpdepRY/Ww8Fxghms0UGHisulq4k1EfOJ0KYtTUa+GQYOrTZhe5UIdERkAROGB3HH
         qEtKSpcCR6R3JGcXlzd1gF9uDK0s9/u1E56xwO5e3zW3k9hADomnCQo2snmzwpfO60tf
         j3bIbPvILvblAypzbI1OsZpBDpO80CETY/mwJf+9TGUwedrMYDZOWySEM2hmjnshaF3z
         GdgJ5pjkE13Yhv7+PNXzSuGFVgDqxgu8ua5CR6xNrRdwFtfF9xOnibDbCN+XQOLjWYm2
         g5cHEi0kbgZGhqH3lo2LvfA5bdSUozq990LOJieoXo8YWhD2kF/1+jAKRbwMRxv27kcj
         1l0A==
X-Forwarded-Encrypted: i=1; AL+hErGd5TcLmPXmURQFc0cIAYbC8H3NoN0VL3dOaekYWJ9HqOH1hN+xB9+yPHOehL8Cb8vYEC1twmt8P7lQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFbPTlW7ra8k2NR7DPqzucO/3aatXOe8ZXbh9QOLOcTp+vya/O3
	md73eJiA3L6tR5PoNGi7aOqQST5DlM9TBmipljQ38585HLzZPphKLudpxhMb2jtNFNH7Eeeq5no
	Z2JFn4hDTSKsl0JEKHWIeab61ZSTsNqfYutocohrwuJ7JRuYzPcB8jP7yE7QA2JVp
X-Gm-Gg: AZFdTZdzpyvsIv6yGBnoXBvrc52V3gldmSHmBPYII5ixcNyaqeux9MHtUtYD/TN23tG
	IzBiJS4UoWvuy3FUcJQTxZryDc8r0k6yBS8FfKeIgiWe3U0kBMGGDnV0lAF+Rbp5IbX1AdCIRlg
	g8881CtquaAiYtkFQ3URXJ0qkZAviNdsQqSgPrbNO3uqEgk44WlbnLcFUZmE4W3sHBhcdLZrB6a
	gXEXy1RXKjMT3/8Y6UA0DvDAnaryrWQXVXxsxp6ADw4J5stYNb9nCQuoijtPbFLwzR3C+Z4ViNf
	kr60jheQSkNR/00DIhZXoInW6Lfw8kyt9qSJuzEZkA0i4QKu+QpbjC6YkhOqYDNgaS7mLZ5eydi
	w2zCqey7o/6m7EJ0aulToDGogWOMujoxb7hqIzbqxdN6jgxhAJGh0GYkKuFO1IZOsZAxfmg==
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr980784e0c.0.1796833245990;
        Wed, 09 Dec 2026 08:20:45 -0800 (PST)
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr980750e0c.0.1796833245506;
        Wed, 09 Dec 2026 08:20:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c11737sm91144566b.54.2026.12.09.08.20.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:20:44 -0800 (PST)
Message-ID: <3ff3cc25-dee1-4283-9789-788bb387e395@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:20:43 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: Add PM4125 charger node and shikra HS
 phy bridge
To: Raj Aryan <raj.aryan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
References: <20261126-smblite-dt-v1-1-0f4f4401db3b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smblite-dt-v1-1-0f4f4401db3b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: cjdkTnn4qK4g0QkSxRjMCu0VT2aiCN67
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX6iHbUk8JKVuf
 avOQaxzW/sCZd+Pj9bgQNaqMVXZjnLS+Lx9BZ3DVrFIncZVFWkuT+KqXNnKGf1V4CycwLjMrNMK
 vjsGOwFl0YQs4RQ2B5QIG4EauexgdnM=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b197fdf cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IRDUBlICDXUvGXOiSUsA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: cjdkTnn4qK4g0QkSxRjMCu0VT2aiCN67
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX50NQ55YgV3jD
 X3fBcBOXk7inj+v/yagBdw7KLnZpwanR4l/YB6nnPZf3e9LCAt+B3ftuUizo2ztIE1x9Z5UHPmo
 DoJgxA8U0+1q+TOWadC/7Do77hLCRI2t0Te9kntp35bVm3b8YF2nQ+WHp74erm1gOWMJmXDIY4X
 v/rh/O+D2pwxjn+KOCeUrZ8NxQbDU/tv62+OHZYTMeHiWf9a2bOPh3vSGd7VhiK91Et1QeBzo10
 14vYjJOWqzUfUEd302dfJOzpUc4NTl894lJOytp0FwNTUaP0Jm+TNeyS494W4FkecOLWa+3cn4s
 wXBh6Hkb4ce3GhBVcNb7HkjQ1HNo0Ru2alYjdcHlZbeFLU6xX1FNFBhZi4/tbG7furAcvHuaw+r
 ETy4FRxsqgIoQJHuAFk7vjglxOzwPHnyhoW77n+pYkeIxJSpFwLXTYMKxyHDkDxXxmFf+Fev/Em
 QC6YokiH33Rw3pIW5LQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090061

On 11/26/26 12:05 PM, Raj Aryan wrote:
> PM4125 integrates an SMBLite switch-mode battery charger. Add its
> charger node to the PM4125 device tree and enable it on the Shikra
> CQM SOM.
> 
> Shikra's primary HS phy endpoint was wired directly to the dwc3
> controller, leaving no place to switch the USB role at runtime.
> Route it through an intermediate connector/controller port pair and
> mark the phy usb-role-switch capable, needed by the upcoming QUSB2
> charger-detection work.

The 'and' in the commit title shows a good boundary to split
these patches on


> 
> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---
> This DT patch require driver and binding changes for SMBLite extension
> and charger type detection to work which are already posted.
> - Depends-on:
>   https://lore.kernel.org/all/20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com/
> - Depends-on:
>   https://lore.kernel.org/all/20261111-shikra-qusb2-charger-det-v1-0-5a9d919c66b5@oss.qualcomm.com/
> ---

You can get the PM4125 charger node in without having to wait for
the PHY patch. I'd actually prefer if you sent the PM4125 change
in a series together with the charger driver.

Konrad
