Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126807;
	b=JcTLOKhoOCk6e4PJ/KglneDCZW0rRufl/QhjTSAYrvI6W1y5kSLk6itoqF1UBCXZcRbb
	 b3QJKyrWeaoE255/wD/apTL4equ/65FVD/4PysCJJUX0V32HxmgzndE1x4Ky7CFpHRnpu
	 D+HKrsHVvGjOKttRAP+wYwEuJkO7H/ftwVTT9YKWwEc+jkIZsP15xqXVu/48zjNye0jUs
	 BM1urJEgLzpx2GZChgmLjQzlcZg5jQxQ3dZwBll2yaaj9dyJYr/EdI6NsWPZSYMmAXvdL
	 xrFXecnArk+NCSqVmLFXBwN2X8G5MYjJLw3ugB1MaLaBBLmE9ID7aJSvK6tecMF/tVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
	b=VES+Ih0X4jk88rb5CL5h6XvJinVMUL/J3toy9iwqXulKOiLZPH+Ipmo1XoHdOa/99kO9
	 yqofllwe470/UvsQCq7twBdOKIGlNtjp1IBRV4C5yDS2wCpO/3OoBBwYwJbQYBOMlVV5s
	 cpVQ4mms1iVNk4LueU/oWJufwIm38rM/WvFUqT/k1Vkp749E90Vm1qOVEPOfxO3gAGO4k
	 IpdxY0U/TC91+OR5Xag8ezBMabxsIgwhCVyZhD6iszbBt+2fToMafjjjU0mxnPQCm/lGA
	 FNEgqlOCJaBJu0xKqRwdIWo6y9hTKZ+GZjhkYecDorwNfebL2PLoy4eS2b1r5izxw8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4lWRbrh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kv9RLVNv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6A7606A332
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6A7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4lWRbrh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kv9RLVNv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQVCc2127943
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:06:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=; b=l4lWRbrhRgqjazuM
	DdIsOQXKeZgoqMwOLUU3kk9IvVYLk1myM+FR+Jo8gf3cBqI+BQpaAeOlFQM1ShMw
	f+vL/xSac7RZwVlLEfsHG/yCLKJ0PEB7GvG9WnaNB5cnU2bTF2Ah7SdBThgUWwXa
	YWRyynx3MMkcvBuQlt9Zwx35O0DjAZlGACaJWrd9YQDS9TZ5FWV+Nb7zV+Od2myV
	SfHEjYdgyM2/Z8QGdHVxDA2y/1ugNpBvjFRI+0W4IQuqzvwFmv8093wRoFu+YKKa
	Er2NN9j5jzcKrDnHFKBQqHQFM/GxcnPjPm5+yBw37iAkhkm+DvORpAi4GV68dEJt
	7ZWEnA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke32mm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:06:45 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4d9d2e261so174567497b3.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796126805; x=1796731605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
        b=kv9RLVNvIFhzWrJV+QAMwHTnHPRaX0xpmm6xyEirCxxMF7eWa3MoVVa0iAcM7GsWhX
         U/8MDS7dcNPKZ7bcYLMP3Bux4VRovFv+QXc77dcfY8yLUCdMhbmXV9UZV61v4aV/H8aH
         ouWsx9//99/aCgLrcMGalnCKhyPfkZqM/LhcDk9wJ424L3OJX0R8D4TKmOsowL0e9mQX
         UqJDKbTQkcPJe5GwRpyrhPc5jtK3zHcNU7wAICTQkAQvXTq/kS+56hFeiEbgHh8uAULV
         nvziC2D/SAlvhV7T84cAq3weh/fBXOgapPSwXVjVvO6yXHXxy7FqRVXDRTr0X1Ud52Tk
         Cc4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126805; x=1796731605;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
        b=YrpRZWFPoM1ZieOAw8nKNYxGZmIh0kFmAqd9qpRwD+ggJPk+tYHRRzXpdDepndkU8y
         rN9Qq5NoqRjy7Jle1MWZvMyIk18GGYyOQsilv5+XGGyt4emxExFsqz110EXfhgTADtzT
         +gxYPmyzbEWTtoSalmZuda42fNms7nYxbBvIgKzmMwipwd43cvBn1DvTRbqSopt8oo8t
         BBw53XUy3agU4ZZ3cyXtRb9nGU+lGqUMTVrJ6mhaFcA5r87ChFGuwLeYAKuld20cpmJw
         3AUHOb7iGwF9mxwS9iTUuQ0Wz+m2ZSswG6VlKNYbH7arnlS1xxMmUBlbPIMqkN3R7H9Q
         YDRA==
X-Forwarded-Encrypted: i=1; AL+hErHj0LtB+Cqd+8X92lzStqNMdgh3IbhXysGoJ95rr2Fi4GQLnbElOPl8N3GAxERxyxHdZGCgPvMhYI8F@vger.kernel.org
X-Gm-Message-State: APuU4Z/N/Se0xV8cy5spdnbvWwTy1wxvYkV2d0myVg9feLMkG+G6Q3XG
	SLDpNAQUD8vxpoFCI0RdnKnIxZCPFP+FIvOg5PxIYbGjcBM46aBv+iSTcDrnMYYRP6aVUoa8jjp
	pvE/GSo19crhi28w8NfCAE2OJPodkXlCd1oEfhjZNGJQ4zaIdTm0ICaoccn3CcYKO
X-Gm-Gg: AZFdTZdzAuBwJxjsMrpy8zXobBe8fwC5wEapH3cSKIbjQqZlylA0vdeRT5BSE3tNc0S
	xKiDy58og5SX4UsFFt7SH4MxDyY6f0QHrEjBhwMegqohu+5rldVa8p2TgWcAAWhMhGesG1dqadH
	MKr+K9JFz2KboRMbKZCOcLJFKC7DxaN1nQscmFkItah42JSvE1mJ+95N8XR9NVEjG8n3/8PszEN
	m88EyzO30WyIzuHMi6GMf4RZvv3Tt+3o9taZwDpXJlqQd1A5SXNsV0Fwph1PdkUP9az3WFDWBV7
	bmjqxnYkWz42GLC874B1AGiQAo0Hm0kt9o0O0Cfl3A3+EVOm9UA7eObifBEt1dVzLONEQ/8eqFW
	hHhrtjRoZv2wbACsmhDQpzj9rIAH9S5MhvkkeMdgBAJ4guhBvVzC60PBrgtg+p/E92kjvuznbrg
	xI
X-Received: by 2002:a05:690c:dd2:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b5bc5c51efmr28620217b3.48.1796126805516;
        Tue, 01 Dec 2026 04:06:45 -0800 (PST)
X-Received: by 2002:a05:690c:dd2:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b5bc5c51efmr28620017b3.48.1796126805067;
        Tue, 01 Dec 2026 04:06:45 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm73187904f8f.11.2026.12.01.04.06.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:06:44 -0800 (PST)
Message-ID: <e10d380d-8d05-41a7-a369-092cee4388ac@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:06:43 +0000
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
Subject: Re: [PATCH v3 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
To: Mark Brown <broonie@kernel.org>
Cc: Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
 <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: A_cHiJKPBtbQq7FJYy7_3HObmI9NJ3E0
X-Proofpoint-GUID: A_cHiJKPBtbQq7FJYy7_3HObmI9NJ3E0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX4XQumFZdx4HH
 d6ZQm93BKjLwdGB6QpZ4WdlyXps9/vfR1SaOxsT8XAJzLa9KqNDRkKSeiM5CiLbzqaZ9SNkwLe/
 qa9VOTF/f4JtaL67y9ZnaEJhpij0g2p+GqFaz99V6wz25xiXooWA9wBgPF7SM4+v87h6ADwGKx4
 pY75yjNIb6hZxXyUJyu46oW/wq55lI5iOXp2IVq5MXKGlZQ/ZKLiIUTRAz478JeNhYsoLE6mjKN
 gCe+WWM8ocyWmD6p3JzEHvxuXSUAwosVR7R0BTUK2bMc22jckHpAlC3yx6Jq0RNcYTPhTaydpfn
 fj5ONwAPg9+g/WKySZGgaM5UnIwE98oiCzWrecKd47DSPdVvLPDR1FhvmaoghTXBTlUd4x6koLA
 WtDdqWLTG/y+kFimwEDl8FXnr1DF31AQ4uE7heySt8jqgOsc40W0DFXSL1HwMVWnRTKh+mBq9Ku
 HbY4toyImKQgXxoX6uw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX9e3i+u80xx9K
 wVm0u5gsEZJ6BC4kPDbZ6xNIzXuMfWWbhn7nWVbw99V67Q5ucmAYGA7J1XjibZCrw/U2lNG0z/d
 TPdYBgtnH0bUxPwAaioMT7rDzxvsvUQ=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eb855 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=tgImvmuW8_RmQlDDFqEA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010048

On 12/1/26 12:04 PM, Mark Brown wrote:
> On Mon, Nov 30, 2026 at 09:22:34PM +0000, Srinivas Kandagatla wrote:
>> This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
>> Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
>> Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).
> 
> This doesn't apply against current code, please check and resend.
Will send now.
--srini

