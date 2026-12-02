Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201461;
	b=hWOgWnIDJtP7M273LMHnvUPAJZu09dB6uYYN2FIPjlNAqDAF7R4RTv+T9hwngVnlL29M
	 /q+F3kzCOE5Ub/OIzeDqvnamcTyNjluYAHiBN82ieliFe3ahj9SCoaxd+aTkEC9xzf17t
	 MU4Ft1nEPAK+dnyHWtSNSnLCEUfToVus49vpbwo9u75yn/qWnYglIvUb9ua/VNulwtDIP
	 C+MPbYI/vKv5SgLAClTVhGMKTN0s09ASBhAMbCU7rX5pfo0DEgV7ZPMoQPTOG6lFOWSQY
	 mhdt/Y4iLAQ/TfL3T4ganqSIU8pXCIO+FCe4wyO+mtIOM1UrVlDf9ipGKaWUMjx0LGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201461;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=;
	b=Ex3xGoc1TRw1wUJNU6tO6qocdoSMWTWP6xvm/3jjRfc18RbyTXM/QEUP/hdr2ESn3fPp
	 Q+Wk9QEFU9357Gko+SV2ybIOXaiGibpdnyO6V/d1oMvIBfQzeTPMF1y/OBILqEERQZHX2
	 3JEP3HiRpoJ9MrUoqnZjGXXQ+H9VdCbkViW32w/+TLwOQ/G9Pn3WcgpBCJRtsSTTG3pRd
	 hn0OAzH6pPPsw1tQZtqt1eYd2fn5P9mp03KfDLA/EpoE8xMqsso0MAxDq107oDr1hpQiQ
	 4Y6ulMp4PyrXj7AydjS0S4DyCygY6GdCvQMYkLTpzIfLd9lKRDsNw9omjiWTZf6DHaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUZdJ1Ve;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxVjVSkN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6861B606A68D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6861B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUZdJ1Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxVjVSkN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2i13576108
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 08:50:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=; b=mUZdJ1VeUsIGpeZh
	m6TTWoh2XuRpKf62kbEObgWIEWEeun2PbnOEGW3WHvx6p7pY8wLYu30C9wPzZAN2
	EC+lZzHTF552bB5KwEzjPDEdOHW60xOeKZHtEIe/mbBRpCKDjHd3sk+YdspHCEQu
	4+0aaYCtOoVX4xw99+AiXM2hCHbN3HBHYtNjPFE3WzIReTB9ZBu0hT+lNFBwyzEk
	9QGi/EpdmtJVk7yeqwfvIXUUqQ7xQGaRveTswg0ODm8f638w48hUQvCX6vSsAXO5
	n/JeVFiPXhxvpuU5Li8UXBVIjMJR8eEoVZMyQjsD3kTV8EzOdi5YWuYIycySB9Yh
	ZuCwlw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj31pr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:50:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fcso486666585a.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201457; x=1796806257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=;
        b=ZxVjVSkNpUSDB7oi5O9i/w+YJDMCe+klT7qhq/igb/qcgqsz+6Wj65Fnhz7Bo7MpHj
         VmYx4DIiDoN0qsoMBLw6Ayh/NuG2tVmJkydT7+G3yNoPng63HGN/KDBKkjT/FLxUnmmJ
         uyOfeKDUgF4L5milIpprsIZ7158l8B8qiJKQfleBmBYZRoERKlzF7KhzTDN9+O7mZiHW
         dlPpwakeu4ZDcylyiCab40uXtkZQ5347DejMXNvMsxca/S9B2IAiAqqau+uKr7uNduDL
         Ao49+S7xmR9l2mkjhp13KHHFqquj0nDPw+ig9WmHr9n4nk0jSTaFCXuoDcaGKa4YJA5Z
         FfUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201457; x=1796806257;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=;
        b=Ok0GY8jK7zO4Pvs3di0QE7lnWxIW4qZp/7btDPrq746E7b6VzmfEY5Z+JMCglnD5kE
         /w6UbHrt8ImF7OkwKRll5kX8fStDRCrdwccazdkX588i+vXOp/SneEAKK49ljdgBxGjh
         0HoBKRJ88L00xCT5XEMifzLoDxHeCx0cAycEkYePDa4XDoOhIEtzDwhSkL8QFjn1eVhE
         +awxplMR3alXgeK5JAGblRYrnCIv/YRY+1AUu8bFfuvEvZ61PuefzWZAX1LrWjHeA9xs
         ooefchB89zd9da1reucvzlZeuRwdnyAsywxZ4I5kdq7faxq02mNLLTFw9uz0LOgZeT7y
         xuJA==
X-Forwarded-Encrypted: i=1; AL+hErGBustv+fusFieW+brTqa7frpweZZvdR15+8Z/wf1UIGckB1denmUoVnTva1bE9kHnDzeF1b1cwzzrW@vger.kernel.org
X-Gm-Message-State: APuU4Z+E0MFmAvcL/VRw9IPh68m2WYc1Vv55IdpRzXZ/2nkn0aVOQOGe
	vT9RBYZIODFoIcY4+wtaiWsDOc5TseSqawEANCT+Ma7ZL5YN/AnHvrXMV5v8KpG5B1JBcFpHAeX
	4NZoBvMCygRyCmmX2WuhTeRWOXHih2UcQbpFHuQnp5KCFhJepT5Kn9x2Tk1LjuCax
X-Gm-Gg: AZFdTZfIro6lPCZ9QK8OeYd/olrm4MR3ZEnGXhtd9Q9AkBDrEvwuog4oOn9yI/pQht/
	vEGmbTjr7qlqgEshosb1RHyNK+OAaK6hL33qQv2Zbey8VP353TN/IO1lu1+Ga+PNY1aydjJdx1Q
	l16dFMbb/wkNon8leKmOkvqPUfTFzVu0557/0Ue1sFNqEoXmKq/XuE7aDTucH5cs0FbtgW2v0J/
	CcQs4vYjmo+HzlN0lphyoKbWDEc+YRliHWzZkxbj99XlDBhQldri2Nb/hAbkBBgwj2H8eaqV6LK
	Sry+5ESYi1fneJRVN0WD75bghZhYSisAJy8h6bkqQbzPm/v3ohHciAYMQphR2wDnzqLPbeeultV
	M3/ONni4wTtb1ItWuYoCR2KCzOm2WD55KK+JbfrS3h54RwNrmoY9rizLktsQmMvkYan6mbxB736
	A1
X-Received: by 2002:a05:620a:2996:b0:949:74d8:4719 with SMTP id af79cd13be357-949ba9b802cmr7251686685a.44.1796201456610;
        Wed, 02 Dec 2026 00:50:56 -0800 (PST)
X-Received: by 2002:a05:620a:2996:b0:949:74d8:4719 with SMTP id af79cd13be357-949ba9b802cmr7251682885a.44.1796201456026;
        Wed, 02 Dec 2026 00:50:56 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c513afc2d97sm1308438066b.59.2026.12.02.00.50.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:50:55 -0800 (PST)
Message-ID: <7b3b306d-ca17-46db-8871-94df0c6a7509@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 08:50:54 +0000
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
Subject: Re: [PATCH] dt-bindings: sound: qcom,sm8250: document widgets
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, srini@kernel.org,
        broonie@kernel.org, lgirdwood@gmail.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fdbf1 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=a1HO_uCtGI5yBehsEcAA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: d5Ur4Mm5ZyLsjzQiyj1HtvM1zfS0HJWW
X-Proofpoint-ORIG-GUID: d5Ur4Mm5ZyLsjzQiyj1HtvM1zfS0HJWW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX164/+bFk2gBW
 g8Z5uDI5pOGRWZdTRl2+zK2+fR2jeKczKE+E6VgynmxbV4pd5Qiot5X7cpzNKRboRi504mbB1Nl
 jT3EZn5m6jgljachhLCby8ayB/sPJKI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXxsmeBv9J0m8i
 O048nVSBTSlBa3dzfqdbkgIZHlEwzWBORs90lVljUo2Ou2IxN3jQKGUk4paCs//0Cv5I+z96jhN
 20/8WnbBtxdvdo6Tc9LFjPhmOSgc0xXCYQxjeRsCv7qKZqEdUU9dA1+FBHaAQbriSkXNNcm/Svn
 NJHJOZmhGiomM3qOldxykzWMMFtECIaNu9R1dyGYEHJqcofzJdEl3p7oKat4YBdLULUAhhKKCxV
 kaep6/3ztP7+zNcyjKjl6bs3bHnlNEvhCsgMEwZ0kR9rCJr7L+IxNbcP8WW0Y24Qk0Nu/SraP3o
 ci9auMSQFTHG+VSS/k9/HQsf+PRNt+ceKpBbvyAi+3kmCOsLKu485rauzFEBc0ly4tvgqpuU8YY
 NU/o1rRMIGufPQcu7x8/I2ZlxjOiv6v8OWH9Gb0GZt+yTRBsOktK2LPZMJOK9Va+IrpN7Iv5WB2
 y5CmcZA2JV/Hyui3AhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020034

On 12/2/26 12:31 AM, Qianhui Xu wrote:
> The Qualcomm sound card common parser (sound/soc/qcom/common.c:198)
> reads the "widgets" property via snd_soc_of_parse_audio_simple_widgets(),
> and qcom,apq8016-sbc-sndcard.yaml already documents the same property
> with the same wording.  The qcom,sm8250 binding (which also covers
> sc7280/sm8450/sm8650/sm8750 sndcards) never gained it, so sound cards
> that declare widgets fail dtbs_check with "'widgets' does not match any
> of the regexes: '.*-dai-link$', '^pinctrl-[0-9]+$'".
> 
> Document the property with the non-unique string array type, mirroring
> the qcom,apq8016-sbc-sndcard.yaml declaration.  No DT or driver change.

Thanks for the patch,

I guess you should have also audited the device trees aswell, because
none of SoCs that are part of this binding actually use such property.


NAK from my side on this bindings change, Unless there is usecase that
needs this property.

pl note that common.c is file that get used on all Qualcomm SoC's.

thanks,
Srini


> The patch has no dependency on any other change, so it is sent alone.
> 
> Found while auditing a qcom,sm8750-sndcard board.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates recorded in the send report; the design decisions and
> any errors are the author's.
> 
> diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> index 1536fcd96..1745a8844 100644
> --- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> +++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> @@ -73,6 +73,10 @@ properties:
>      $ref: /schemas/types.yaml#/definitions/string
>      description: User visible long sound card name
>  
> +  widgets:
> +    description: User specified audio sound widgets.
> +    $ref: /schemas/types.yaml#/definitions/non-unique-string-array
> +
>  patternProperties:
>    ".*-dai-link$":
>      description:

