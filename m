Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499720;
	b=p8sHzokAensc3HejbOPGe258fZ1MpWxj2qK7+YZNtgmtp8NKWCbNX67Qsh059P3y+N5y
	 mH52KjyhlgwuQtaFKqtXJckuAaJX9JIvvUQD7xeCh50jBzCIX6kO+8F3K6Z6GUk7FDqLP
	 GUUSS9eilIr20avLIY8CuTwSQwPM04xbwM/cxjOd3x6fI5muV6GFkA0qSAa0EGoPKMPMt
	 Y7xfDNU8X/h8s3M9Q870u2qwuw1o9/QuEnui7UQ/IwVLIrB7pR+Hlx0x9Nm0sgMebfC5Z
	 HJJcvsinv1p4NN3rpC05k3jfvzZKNxXChm9YAx0J5jE9c/RgcEtY4nsIYvwGzFDz4vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499720;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=;
	b=H6TJnEOMoldVUvNmTTI3pFQ3VINaBTKJCPbIEdN2bv0ODbopodNCVwYusoVW2orgGMnx
	 P/Pbu5aovKKEz3Y6cjtox3CDM7As/vzXMR0zkDzFdlWh8qAa1eSs+2ABTqpBL6Cgrt0y6
	 b5n/WPjGW5Xu9o6U9XLzCua+Jfz7oYwTxisnJaMViJvTHKHR71neduXh18iDPvsiNDYeV
	 AVgEGsArkl6NncKDr78jYk7m+vhzNKkGye6ImkQy9wC2ihEdk/6zIkcjqmivDs1AghRld
	 JDuIYQ/gpOm5BA6WaK9OhInn1XOHybT5lTtYWzs/n0XF5enoFJrj9CrHfZvUUmMHOew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jvA9wZVI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8zbtlNl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8240F606A33C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8240F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jvA9wZVI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8zbtlNl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7btx74127793
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:28:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=; b=jvA9wZVIHzqA12lx
	nQDVqX7Vn7JnxS70mCTzf/pPbeubXx+6qK2DG0j7xW+VNAu80dAtG40R9e3zigbf
	fkmiAZTito8itmfjiIONUxgx/CxdqN2DA/JLW2WvzobbLyY4sY1eioIjwIsRCV4b
	OOAiZrkMWTG6wlE/y0pbsQLqkJ7Lf68mufRYtVqF2hwrg1Xu2Wm/MN+7DWK7oCF0
	ghskvHOWeD8SHjFhZxYgOM3698yvBpGXUMdgjuXszZtTSseOmqkcbDJNVs8USGX+
	BgjY2LuMNBVVH2793ovAgpGn0FYnD5S69VaekcnYFq7aJ+4qkY35MDUiOqmOrIKr
	IffcJA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2repx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:28:38 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so1473051cf.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499718; x=1798104518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=;
        b=X8zbtlNloj238Qyg5kMYGnEzxkgz7HeDWtoI1HeVSY5lr/868/yaMNjhbSOl8KWW5P
         KmvkL9aI9Oml7xJ2CBS2E8O/r6+5N03sN6vt0GcTHciFDwHc6B4aFNj2dHmHsVZd1TW/
         Mzk4N3pSKhTqZuSsO558rHnyt+Et+iunhuIffR7ZJNN9kkVTqLagM4ZRRomALvQyQmMD
         2MU6UeNCMuPsuL8E0WHzm90nIxOcQiMi4230oDkCIJrsqXbLDgzLWsacvYLy+3LPnIab
         gzR8VdsiNsG5ndoGOycKbqN7J48rEnEc+oB2xg4KwLOfO26wxwETCoN3agMn5ny/nY1u
         i7Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499718; x=1798104518;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=;
        b=KCWv76PmJpK33CwC8HfPrN1RWQyC2NlTCwgCpI4s3GGgkbmu5oIIArupvpqSnyNsTU
         7urVYHNOTX10ra+OvA9hMKRrstEgHF/bmFG+usEhykyur5paIoaqCSMAx1/0MBWWsh7w
         hqlYDyV5mYs7Ix/Zq1IJWboPxL10Zt4FAvMR1X0/ZiVi9uyRYEQBQZ0vHA7I6MgKyu7h
         ITGkgSek3gWEfzCd5ssmtpdaBtnhBCfjb8TUT7NkXKdYhRQClYaM1m6Mjx+eBgv2lGBL
         trH4GtKME8A+WycLPee5HBNOvlxbmfWvP8SmCLrQYrZhCSAFcF5gTQtsBiOxdlzhhyhm
         eehg==
X-Forwarded-Encrypted: i=1; AL+hErG+JIzODZ+/vjJqdRUaE4ZXBQv5U8R9f9efXCH2De9WbgFa0a95stEPa5f7CEMqTrXXLjtFLvKQ2/40@vger.kernel.org
X-Gm-Message-State: AB4q+uGJcJanUsUsXFjUIdytCazBHQtF5tLXcXwCgldayMqrZUnOz21i
	tgfKns2EKROMExNz43qE1AOzpTyubV7PlD08ecLZmHqMLyFUyrLQHnDlYS1HrCi65CGuNbUGekY
	dAfurWOniOcn1KgJYxBElCH0T/i/ll450aUqzbDUbN1XKT+Je7SQYjIwRqQr9P494
X-Gm-Gg: AZFdTZds4Lz7xXgiQitdgnI7XsZKTrlSmLk0jsNA+g+uTHTgkP9arrsYIe7Z75iklnc
	dYHVwGigxx+JxkRfkyP7zljE1QXcV9uhCrN4jaCT38meNZIffZSxz/051F53T0yy5L4lPFR7XNw
	GlL52+BkIMmV/Nw3zqA2aXFpXtpaYu7abmo7qXXAv0eHtIB7du4wXepODQnqExUpY9ZQhDjFjwN
	IVAz4u4l9YrTFq5qijsBQMWm5fKJfvQNnflh/xv5EfTomRfpkwitPLnNyMDdrhA8XkxvF36BRJ8
	WxlZ7hJBTo9auvHbPO1QdzJAJ72Gqy7k2ddcaUJV/vUN6T8so5tZZv7a+JgwHvpv9W3/H0MlIuz
	SLwmet0frXbpvCBXUQZmYsidqq/Gr2ZPGDonBBmr0cGCwtIT3JbYKxNq3Q//juQqkFn1ZJGog5p
	8APdnjWg==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr19064701cf.3.1797499717585;
        Thu, 17 Dec 2026 01:28:37 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr19064341cf.3.1797499717098;
        Thu, 17 Dec 2026 01:28:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm1407693a12.23.2026.12.17.01.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:28:36 -0800 (PST)
Message-ID: <c8bab8b9-c20b-46c3-a388-0b678c2aa2af@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:28:33 +0100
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
Subject: Re: [PATCH v5 4/5] drm/msm/a6xx: Factor out the common BCM list
To: patches@brar.si, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-4-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-4-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 6kP5jzfEr1iZjHJC24rodF8AiXkHaVpw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX7BgUShRGvHmQ
 4YWMT/oEwP5lt69gNTwFUqjHcPJBdeW0uXN3kI04v7tMlbOFPcAuAeXOFd1TeweT9PKnGv0s8Vd
 2LlRq/CRardjqFTsvb/iLdku1WWqDzs=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23ab46 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=PGLkrGL7x6EnqILGgB4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfXwvOoYyGTr/4p
 vEDF51NbMwyTzItX+KClnVW9j1OOCiJYaeWcrYKSuuY0nsp1CnlMf3TTK/qNX4ZOgv5QtBZF04M
 iHpn1CF57N3eppUt+3wp8zngf1yGW8Zgiphcr/RhuHbDm9PzTHT3igaO+C33JIN2QsO+IyTLCYs
 HBuy+YKa74uCaBMDuzyqYsjVdglfk8zlpBMXQcNrsvnKw6/oX8EHPSfr6BnJ4/oEYbIPtukVKeH
 3FJsifjZp958fAt6TPgl+K1Wvoz/gTGv+P6d7OhNT5900zR8QgDHdDZ+p9+RkfJRMWRyH/czY4c
 D7WQXbUhgEB8JxtKFQd+UGjCPZyG8sgc3/hmteElr8/w8xTDK2Wcy9br9+zmY5i1KHAtLkXJ3GB
 irTKmTeBOyf0BFz2boiV85xZDCrFM+zHlOkXIbTF/VuQ1sgps4ryt4dv1aZ3tgfJ2BDmykJtKEl
 fzZFS/lWl53yNi+CYYA==
X-Proofpoint-GUID: 6kP5jzfEr1iZjHJC24rodF8AiXkHaVpw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170037

On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> The A623 entry carries a list of the Bus Clock Managers it votes for
> (SH0, MC0 and ACV) which is the same for other A6xx GPUs. Move it to a
> shared array so that more entries can refer to it instead of repeating
> it.
> 
> No functional change.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
