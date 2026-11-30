Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032201;
	b=yXm3pt9xgwlWBBs/d0sNwEO2SBje3eqXycC3LFroT7gLGBK18ihagdO64Gte6Q4OxHHn
	 4kfTGyhC2JSfICSzhEqzkQ4bbrTjIEOCQiYO63pboK+Tc8HtJZhtwjZC5kszcSNYlc08W
	 mgUViAN3RbELMsENx+5W5VNjVKauE2XnndGjo9LnyxD+ml5l2qeLLapzCvisXg7CZRtjm
	 lN3YW0HAMsyqZZmpqlyCZTrCY6aYuzwUrQ/Shg3l7u8HZSO6B5l4MYQ9JWm2FTG+LrNR0
	 +rjqC9qlPGIiA6XYNyX0JgZE7BO9XpbfYamtCODTrnZhiW+6bn7lRl1XcEBoAquNvzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
	b=f/6wWCAFaGwkCTFvNQKYqhs6Ur14cY5YwuLa+R86JAwQYSb2gLI2T/REMLkxJVS3kgOT
	 R5xjJoSUCiWYSb/3KeUFNZ80Q7zsudSQT8zMrtwrP/wwuZOaBqqVynUg8wBHD+M6/z1sA
	 efNDnG66ETYj9LhjpAXChKOvZHBR36IeoqU2XQhBMMnLNq8OkSfWGT17UKabBR0fJ4+do
	 t6+2wodc4aZdUdOfuO0Fl+KXWA2w5MeQOGadKES2hdCON4sM87nNjNTE8TkKXH95Kgj+9
	 cTAw+bwEyHx0ylituq/ysF2xge6vdnVEMwt1tOH/1gY93rGDFpR8TAziTbP1pOIYDJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OIEt0g9m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkqjWYg+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329F3606A337
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 329F3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OIEt0g9m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkqjWYg+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VPOv1359230
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=; b=OIEt0g9mXnn2dJE4
	k3omR7l0urXU9VVwrFx/0zTPCGkunyrPXduDtHO+zSWd/NrXJQGDfAVL/pALjMXI
	3xiKlr9Lhgb5gI06M3iKOWQ4Znwl5Z7T4307Ci1+neAhhDBPuVTVhDcMB0mfop61
	kcUKm/6DZonXbAHGA2Gvjz3ADmLf5/5khjTtjbpJEAkUJROvUnsvvb57ESS7hnIX
	In7ykv3pe/QZINZiySBDugaBfCW8CQ0V8H1BuzHnU4htLy0kvYhCoQmM71QaaZP1
	ejrmKt3C9x5VQjHWlIeXaT4g59HxGhL3rzC/cJ+7OPlUecAJJLMk76bYgFQd7p3j
	3Emo9w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89dkf8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:59 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so24932931cf.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032198; x=1796636998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
        b=AkqjWYg+pt6J9bAg3o4YYKOIDqs9oDmLmLWbWI20J33ZLEe2FyFXrXBaq0sh0rWvwL
         5wK5V2LvRf9de+sc6fZOrvGZpkLhJZeolwuPkHnTPqTXh8F2Y/nSqriu5S0OtwehDLKL
         N72ZdYjd/bxhZGzjxSlO1uAGjJLwCxxTnFIP/+e3IA9wJg/yrI3FdbNHuvbOIhDjjWD3
         dnhMwGqweqwKdqq3FTjAokQqLgvNU9FwNvJlO26AYlp374CoDfIm/3TzrH9BsARtGS8h
         uiCSVEvMQVbXjyRSl4m45hDH0LmwNUHfqlEEGjvhVN5cn1yQV+2+3A6HN7uzM/SDqW8U
         Tvwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032198; x=1796636998;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
        b=MyDgxN/7UUa3SHKY/KEpjpZVT0hyjWOPA6SMeoYUfCfWm67OUE/n+AHo6Bl6BuE3kX
         z4igeUYtaA1VHoukwpXYPTXAfoYfodtrMhR7yf7+tbgm2L6GseezSnFus2zkAlDAIAVd
         jph72yb0nlNaRdR2TPUbuPLmUWptB8bvzEiM+6V64R7WTyYz85LjQN3ceZc1BQxv24Ez
         56SkZrKLW+ZtCe+eEb06B36wHP2nxGsz1eI4J7Aok7P3aVFlym1Gv8kkfsNTnAPn9q0L
         fCd5OwHzMRawuqzJ962fh0mVg6H0+cxVFV1M5Y7meekXS30QRyGLfmmp3q8WcwlCNTGA
         x8wA==
X-Forwarded-Encrypted: i=1; AL+hErHLIMxGeoHGqS1zTM1PuNHvt5NlQe86n8nQYvaeQIOCDKhSpJBaJ/ZR5Ojfr4A/N/onEgKdkzHDA564@vger.kernel.org
X-Gm-Message-State: APuU4Z+4I3Iux6Ww94rH5iVIKLPJBAGzzKkKBT3r61+IFMPUh/5QrcA3
	J9YoZv46dYsWnzX5zauu4BaKeMlSsaG86l3Z6ycP+euw2iwV0rh3zr0izGdiVBk451rREo/GR6a
	jabmXFQiLCUSuy0lltI3x0lTdaXRyVxspPMEyOWqB5Y2AfEnwYj8YSQLWR1WwlkZT
X-Gm-Gg: AZFdTZdVlMRkG4gXZk/6OHoVWNb+DggNc6JZNijnFzM2dXIabu36ozSARqe0Xa2aA1M
	9dpTYv7C1XV3RPJu1H6FfIY4S8J969dVWtAxhJOBppzJQA5AbVPwhkY90OltokdxGTZNO6y/b2E
	NHUGRp+v0JbOC2Y+rbpIyurQc+0PzUATL9D01SIroTu05HXE4xGh3n2VvCFL4V1j2+QGvS+cn81
	G7Fa4OohcRV9LftS9eiRQvrd7ZWcRs30lQrjxfM6TXXQWnvZrpbrJBg3n07NrYAXir38joaCdsx
	0CbZqIhkUuI6sgQdsbQs1A/9wKM/0HSzwvGv6gu1FcHImFo49Lc6hFXJu2HC9GGo3aRsurQDZsh
	5UrlexUjFc6S5ZWPpHLvg9mhuXx5/iChV9CXq8P9ZfB5sVq0D4Z7g3sTK+vjmTG53BFTlV0M=
X-Received: by 2002:a05:622a:e411:10b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55d769e8959mr553550691cf.3.1796032198555;
        Mon, 30 Nov 2026 01:49:58 -0800 (PST)
X-Received: by 2002:a05:622a:e411:10b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55d769e8959mr553550401cf.3.1796032198125;
        Mon, 30 Nov 2026 01:49:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm159169766b.32.2026.11.30.01.49.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:57 -0800 (PST)
Message-ID: <34b51907-f875-4445-ae33-ca4e1d4c8a46@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:54 +0100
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
Subject: Re: [PATCH RESEND v4 10/20] arm64: dts: qcom: sc8180x: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-10-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-10-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: FltTzkJIF97dvTLIqhmIfh1KggO4l8Rt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXzvKddVyVH+dl
 c5qB3TbF8at34CT7f1ItwRZVf+AgZlOYV5Hy2KnS2EmDc1/w7Gmu4O2MLuwBXQygju/CyESHr5i
 zv+Tgb/B6ZngILdxPSaegMzCVbHt6GY=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d46c7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=DZhV75aefbaiF617SlkA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX11tG9gOXs5to
 izhjc2ttTLvUBz8HUC7z9dEZtcw1xQsqbZQY/nar5jw5sDI8/rfn/lF560m7TleFc3EiB94UL7X
 yUaQP8iD8/IYgVwEtGs+cBQ6jZFhGJBA3xDhkoqPdtNd+ueDfim7YzfG8nVyClGxf/1jImswwPI
 y4v39baKIzkFYAREEMqRRIvmf1uQHSy8md4kaMFfqcNbrfdHz5tcrw+QQU5dn6UVfmGsoTNmUCK
 NPMLtBOBj4Lf1Cp6sTIrwcX0gcXBbRB7sl5kyswjjVvgfRSVwyNF3fKXbhX7wDA6EsIWINpzAEZ
 hewENXWBy38em6EP8xqLGP+HpiROVr3re0KaosrHGLNOHh6mo5Pk+AaNyiAKNNN7wqw+SP9xwrl
 I6G6ycK4E4zQIFLqJDS2yRbIkm8oHR0rYP7w6WKZR6hqYfSZHjEoC3vB0VNNQfjUQ30iJqZptJq
 7JY3dXuFRLgoSwy9RXw==
X-Proofpoint-GUID: FltTzkJIF97dvTLIqhmIfh1KggO4l8Rt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SC8180x the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
