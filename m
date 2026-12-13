Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170706;
	b=je/J79kcNH8pCyAoRVuJJstng49a0ZegbJLc9Q8/YgE7G8D6Tr0SS0c1g3Ly2iZd9c97
	 bvngGjiEkoFMChHgjm7c1uQe0XEXYsEj7XX4YjTJxC+q33W6IvsB0y6e5mFbrM6n7cotu
	 NnUUpoQ2JT4WSP1Hy64iQxm/tOKSPeVUYxlmJ9yM07HVUhpqEJ7F5emimgeqK4+SMiqoz
	 ztJCU5vcZ/d4GZ+kBtbj3WXjJpUGlZcE+K0lKmQno+uVidX1pyNv2JWwBsuCPqeGWC0hj
	 Q03vypEuzXFJk47GaVkwtDmPBabjoCbIqDHIp8JeAchDtmpj15+ycScReG8/UYdGluA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
	b=koTYvPaOygobtnEWpfxZHO+AUv08NWqUh53x9drlnJMxGy1x9/uxTmxV+FGHEeQMaX0q
	 536vtQayJhanfxrXRpmRiaZQ4ABgmu5Pedk1aFZV52AJGS7s8+yR8OHCqy1E0uL1NnI1Q
	 GI2AA4b6tUQpdT7TEzYXLWREjkUhyOSe52aC6vcrAQVhFENSVi/bPTy7UNIPNy27d+D5r
	 ssgz23PRk1ezoGhT2KUGZJKCnic0NWBlKKkdYlyhL8vrOxlVDGc2+9WxMZdiCqWCw+gPX
	 j10db/9dizg5U12DnwoQT4M+AyOE2IZmareJ7MJjjlGuoHkGDgFatu+/z0826UPZohA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU5FrwkO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WujZBGrg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D064606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 14:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D064606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU5FrwkO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WujZBGrg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD6KBwv1129421
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 14:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=; b=OU5FrwkOyQIAkOSm
	VW3pawCePlpX3FuGj4ZLiM4RgYse5wOSHLexpH0Suz/i+xXuLN3lZX28vmRdEL+N
	NUPQ15LF8HgXsQ1J886chWQp+WtZTg5P2U6tmb3VU1v7jpEurk505ysvP3PdchKH
	sfVZEOwCo8DGBmkx97r0M7X+T/MGu265I51VPw8A+PHUzGDbJ2ZXUOZdZu4I7G0B
	CnGfvSVd6DAk2JtzCQt6q6cizXIJtj2gjrJEDjoZP1QB67OGsFV+zJVm3zWBVHzr
	du1ZwOvSbzLpn6iY1wHNifscyqbNvp4dvJuaGegSDsrOuvVjmdFvBAiibwAfYLC5
	UjE/zQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygtauh6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 14:05:04 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1a5506329so15484025ad.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 06:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797170703; x=1797775503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
        b=WujZBGrgrOeE5tKGGMLl3c7NTui6aocwVIhbaji3N89xDeM8XoIriqovWfxCraOkMm
         v/BqnLuZGeMlVhjIJ5ZT5pTFewzEbGnvznnCBHGUJQQZQqOLVNAAopexsz1lehV/VFw7
         cLkiDAnDeNXdVaPSJgAHnfh0LYjeHq7y95n4FHIuBlHTEqCA6tOWaRqrKLPmyJ8OTHau
         /1DlRagRrSAuns1wLlvkveW7DPuI6/QUgNJKhNy83PSgOhp9wGHdxutQfX+hpSR55FLt
         zjgIrcBscAbinfrL5Rnc1BugtP5f/FnnIP7XqMLPFMYz4cv7hde848e613JxAvTzsJPx
         yEMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170703; x=1797775503;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
        b=ajjRyGe3CAEPZHqBmfKDIvLeWdUzY3qMDs6eCia3vcOn0/yGZBhIgRgwHklVieRTpf
         Sn8ic2aF1/nuTwzH98ATRVeLzMlghvyNngWLHqDtRRxXdkF+94x5H3vK9wspqtwjFYXX
         Pl6kw+KNmHIHIb8dbGH3bPXvqoZv6yVKqnTkLTlQtj0Ue+ELcSlNmSyvPHcUTDqlTmsc
         Mf+Hrj3QA/Wf79UX0UIh0X2CVSRDMBUPYVZVioTgwqTP5Ftg+r20Gm5iuGwwB/oVcwy6
         oeimeTKoWKEAb+5KOkSVjQeGm/rkcorvmPBn969TeuKGbkTjy9UYiKi0maWt9EJ8CiHT
         m6dg==
X-Forwarded-Encrypted: i=1; AL+hErHIF4uteb2TjrHzCpx4hoa31vnresetXdMU1WOOop3pXEW2ZWotvkU4pcJtVN8bEw1azb3hRMmP0sj3@vger.kernel.org
X-Gm-Message-State: AB4q+uGvTqIFLf804zkHqFPJtSG0+9jwUznMGvjych02RRzdsVBCurwe
	26xDXV7ePfwrKBmNsipQjY0LOM8ZoPP0Rt4zNncISyXHPO5B4P7dDL84pKFgvWacB4M/+0E90bo
	vgi4EcmNekk9fBLhoNqXfs0F1jk5cC1H0OGEDntk5OH4NrYwu8YJPrPhfw4BIxqYH
X-Gm-Gg: AZFdTZc4wbQcjCAYFGWHF0KJ0rICptnykrSZA3pb2BVUF6KeKyz9BtRbuEaEdDwC+vJ
	yeczRQf1O1f7CouspGO162yDSe7sokW+JFdrbbMINYsHTsqzsTPxmOyzaMq2JsgSgwJJk2/l2C4
	1JJKDjcue9lxqIXFRFx9zviUjx1R15w0TJLov2G6HtSJjMmTVjThM21mxa9kRk1sazXB+qZk4lB
	hNKHA7lVNSQJPNmmbVmhfM4TBHwTazdavPks/yHZ03kG26qTJEBkcY/dYZPmsdA+4armRQ31v3Q
	jAxbOSFgNW6Ru6CQqLcz53KS8r4pgPOP33eeMQyHJELYqRnqp7Z9Te0kYR7z7zZPidCCkkKJZ9V
	QQOqJZeXueUERMi2utBTRusWoYuYT0QyG0/tyYnPDNmieVDhRJ++gEm5/i/5WjyG6PIkaOrsfh6
	H1YlM8v/SPzyp4LVBE96E9cYStBPS+1Ho=
X-Received: by 2002:a17:90b:528e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8dd7821b3mr2639317a91.28.1797170703206;
        Sun, 13 Dec 2026 06:05:03 -0800 (PST)
X-Received: by 2002:a17:90b:528e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8dd7821b3mr2639293a91.28.1797170702723;
        Sun, 13 Dec 2026 06:05:02 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm7225011a91.3.2026.12.13.06.04.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:05:02 -0800 (PST)
Message-ID: <0b7991b8-cfb0-4c90-8cb1-65c4b379bcb5@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 22:04:56 +0800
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
Subject: Re: [PATCH] dt-bindings: cpufreq: mediatek-hw: Allow three
 performance domains
To: venkat.yadlapati@yahoo.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Hector Yuan <hector.yuan@mediatek.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1ea610 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=CjxXgO3LAAAA:8 a=z_KsGiDwOmaPx3t-o38A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NCBTYWx0ZWRfXwOuwjzsJG9Vy
 0z0Rm/629n6Ynb7hldLK/WEkE4gJKJaaegnx0pdcRF15vSVKO+ixT7oBjTjBNbY16W1Ru7d3uji
 H59OpqrhdIVpEuWUDPxrOlzr1dNA0wZe+xRjErsMT6bhEpUQAyZpga9Xyi9iaSNZoyTk2IqEYp0
 Xe/hCU/w+ON0SYeua783RUEySSsQUA3evm5VofBQQV+VJ10VxBmhNqHkntDY630PTgVGlgt47YH
 hLDzCzQYz+Khjc/YNVVvSqMExjdRKaNn9zyj61SIuvN2yFtOk6+ApoKZv4VJS3EXwxj1m/YR1iW
 1hFOAwhMRMj/xqxskfp5/+Zud+SKwaupN5yzMDBwmcdZGLn40uo1UmA7UzQ66anNaxOZZPVjBIa
 Z1O3m6exukyXWM/votzGmTedqsWr8sGKDrOwTdHKVvavk1Mqwn28NDNBAY0UetjIU5384oqgdlU
 UseKYqpsG3VascJ5DAA==
X-Proofpoint-ORIG-GUID: VWGx1cKpeG8p6hA37RsixAAhh3B7Q9uS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NCBTYWx0ZWRfX51Rv4QC516xt
 v9jdqg0es6Q3qPVcHqGjJpDt8wnsdnftfhb6s8MbxRC+Wq5hcaYKBpUdZNyJm8vFbk6xrjgLNcZ
 LN6UE3YpBt/L63OQ49KDWfiIf5dcS68=
X-Proofpoint-GUID: VWGx1cKpeG8p6hA37RsixAAhh3B7Q9uS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130054

On 12/13/2026 4:33 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> own register range in the CPUFREQ hardware.
> 
> Raise the maximum number of register ranges to three.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>   Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> index d0aecde2b89b..3cb32c1a84b8 100644
> --- a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> +++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> @@ -20,7 +20,7 @@ properties:
>   
>     reg:
>       minItems: 1
> -    maxItems: 2
> +    maxItems: 3

Sashiko's comment on the compatible makes sense to me; could you
please take a look?

https://sashiko.dev/#/patchset/20261213-aries-cpufreq-v1-1-301f6418863a%40yahoo.com


>       description:
>         Addresses and sizes for the memory of the HW bases in
>         each frequency domain. Each entry corresponds to
> 
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261213-aries-cpufreq-f682ba45381c
> 
> Best regards,
> --
> Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
