Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860082;
	b=DAnw/ZNw4j3xSkXzQiJ6fuJZCcy9M61pjTtcfVYDJOWfYvb+aeFfk4SvUynSDdra3IEK
	 vpuQB5EnK9va1KIK0M5zPD1W+aCf7UEt++ZxKtvoYSaDEjVsQxjOoqe+gRsJXHIVhhkpE
	 ST+5qMaNETvaBshziQpnBghYyJ+EywQtUu34vLnJyV4YFX9JxKL8mAjbqbnNwGhpym8Y0
	 w27MLyUIplpN3wmyGEtBndZUvJ5uj20c8jdGKdab7zHwHdFkbNT9/aUmTGIIdW2d7ClhE
	 n5J+ym3mHlA4aR9fPfn9+AMBly5ehakgSinoaZfPP7xr/fVZgC5YaFHV8BxiemP/jow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=;
	b=BKow+7Ow6BLQLpuFvnLlq7tgQToTHNTPBPsUgLRWTH9CYfktvze9Cqe69xK4SZ9FEEFV
	 uPs5cqluvaF1Sgr7WwmhQzGu2YjEsP5TUGtrKCrQCsxl/UQbDXoNWPaAapahQPtbRbQbP
	 UllE0lZlULwO1+qK1gYBFVKSX2aVMOOjixw0rWrEoPWIbM1Um1/46JxpRpl6BY3vK2V+K
	 twRZZyPPr1pb+4EXubb3hiCUIDMr808Ch1pvVYVL1L9PvtPAUcn8f4PtmtghTHrVVwBGo
	 eKaC7MZlLdEMB02PflbzPKqZyTzjs9+dfeutMya7MHASTfJTUtFmSBGUpWuHbAHuvUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GQEi/XC/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPrRJCre;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600A3606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 600A3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQEi/XC/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPrRJCre
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBhtIb435778
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=; b=GQEi/XC/P5wFelsl
	zHgqvUS6K1lNe0LqdaLZtqmtQoesPcQDDDS25b4/JKYLsJFEx22nbSmHrrnC4UOF
	BI3BzP6Y4BEn0MIrdL6P9+++tyu8yNPzJuoTM0pAdATyI/4qLQRYrHzEYm0aza29
	XhCZg44XGlsdVD5lCj4jj/mvtLIhQ5+qAIO4QE2m19R6hI3k795RpT8ldI5uoP/w
	otOdpXdkof/wgW3BqK2ikUpjgDOXSnis2hpV9pLyckfzhwpUDkWzOsB0FF2WqUs4
	dyl8221LqCwI3RazLWaAYvgJQ3Bsc09p+gsjPxBsh0XidB5CmiC+mk4pZLa7SBdS
	nJNWuw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge8ag4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:34:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b17eb5792so49202285a.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860080; x=1798464880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=;
        b=IPrRJCretSK4QkQ2RZvLekfgGgTkJUO44YZvjmCpph6Eo/QPz2/+x8hIV6orKSir8r
         ZJ1/6WOzRbrGMgFveISqLsF6eOqpfTpni8It3hkui0Idlj9i+GaTxgncSlPDwGaYudAq
         rMSNv9OqI1R3I/jjPbdgm9x9xLAa/9umKC7eBFFwiSJjtP5foY7MfxRZ81lfQ+Qj+kZk
         4munMVUUIKpSswLQ2lXbZ/2xpp8B/qyw6bbu+R+WkeqMinWkY0xiQPoHgdv7gOvjAfZ5
         Vtv6U7TSiLBO4cSfiVVWAYqDaXJiWLLXMF/9HnQ70QXTrUT0pZnY0HIsiiynD/BrL8e3
         401w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860080; x=1798464880;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=;
        b=YcSghcubDnhDQBwZRTN5Unx66R2BccL+YbzSSIn6K97YkrCRKpAHeLuH55W7W2QTHC
         XYjMiFHmPzHjISVNxKNVgFMC8BOTH8+2UWfXmbgOVf4sTEK4q1VFKTFJ37O6islD/4Ze
         0TKtmfkhZkKtJMNgph7P+YLliwzP1OtMKt3HgznUIW2+At4CIzelefEHeCrpjSMNVAX2
         SgLxEvQCrKhcnnqKCvyeDLBYSyWzH6t3XS/CLDnrgW+qmqedlOOSWOXH3Xrun1lBjLVC
         08HmteL4iv3dZbzziomxISTsd4udxKdmqvEGbc7vUe+yiHTEso5XALhhsuYSN6ImWIcH
         ke+w==
X-Forwarded-Encrypted: i=1; AL+hErHYu1IBX0kl4mEMfMhBsin4VsK2NMyVYr+FqmCoiPL783QF8RMOLYdITbP+IzkfY8Fm136dBSWbloVr@vger.kernel.org
X-Gm-Message-State: AB4q+uGzz8rzC/KDz6GgA9RFylzBAnsLp7lemR3bUJ+rxC59/ikDRR4X
	ouUyvXt4sd/I2uEbethI1b1X3wcMEjcRCE+BJCGCfVQT4NLWH3cCCruQB/78p0hQZiSLDs6HJ9M
	zPnTRaeEeZ8fNEQYXdsV0Bm7d2B7LlBakOQ/S889CSOcWcfsbqKN/Om26WQos4AZM
X-Gm-Gg: AZFdTZcDIRpwny44Va/Rx1CXw/ALTR3Kcd1Th+wc5leWCkqCtm+9aJyQ7r0Ga/gN/tN
	vrUFLil14xrFv5WlbDfvws+P3Ly0ZKM9tWpHmVrtGiClk6QDchllX0IBQC2xRPZHGhWvsDIUfMx
	MdzdWtNteS8wEK81qK27fYsn7Dupov+ve22N4Usd40eRs3aTKwbLMql5tQzCi55VNPqmu35LFxD
	+XK0ZCbQRX/uN1dvZFlkcaQkIHY3KVcWoc5JwcBFlHjQKEeOxzNwsH3lbKzWxj53FM2I4OpftWj
	q4FnTsBwETngeKDZuFNZYRsWIwjJeW4nV+79X3DdNWkgo6th8QxBHR+JdjhIFw4qoAvo6VO+aQS
	j+labpc2JFp1gQE9WpmZx/T6LFiTI7Ly8fSf1pu3vbL60/RYlLwjZ98VidramSu2dCSBSUP5lcC
	3x+glqNA==
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr39639785a.5.1797860079548;
        Mon, 21 Dec 2026 05:34:39 -0800 (PST)
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr39633985a.5.1797860078972;
        Mon, 21 Dec 2026 05:34:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f618c5sm1949138a12.9.2026.12.21.05.34.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:34:38 -0800 (PST)
Message-ID: <989960fc-1493-424c-b2e5-4fc7d94b0e76@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:34:35 +0100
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
Subject: Re: [PATCH 0/8] clk: qcom: camcc: Add MMNoC voting for camera titan
 top GDSC
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -FP0-pt7q9KB7PgPdxjkandjNnc6Lwtt
X-Proofpoint-GUID: -FP0-pt7q9KB7PgPdxjkandjNnc6Lwtt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX9cmKIqw8Uf0e
 gSYEsHnxieYn9ZcBiEP/Y9unBKfgFJvzUJStcmpZUg6KUmsqsk8Pmzvr7rK/ByZoFOj4JqP4HTE
 V9J/nYKruRVmzLhcT/adNw0Y5jWncbYpbk+2nnJlATWfIMBMsHzeEMDJED/Gt56tf7X+F0TSY/x
 fu+Ts0Uy/bVQb3D4KO4ceSgiNSTYFal5I8uI56tcXDCKjaF2HrUD4IiC1fpwj4IcbW0LSgyhwMd
 fikvY3mSgnG8TpdN3wIVcFqVUFtWriy1UrO4KGneC13kKqLZWtZS7BjmhfG9HykNnQ+S6KSrhO3
 B+F6LbS1c9f2wyWWJ5fWjR4K3043zpLlNfYUN0P195ukgxD+Ci61WdUZrZYlG6SaDi/+8XqH71h
 oGwoq2Yp3FrHa/DNrMl4P0SLDEpV6KYZxFnszHsE7zd1j2+EAFeSZewU7+FrK9VfTpoMf9tSUbE
 x5+kL5GAHrE5vsnensA==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b292af0 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=etvG6ygxzaHog39WdZsA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX+oQ+4N/rxkyj
 bECalKvSO/OxSyGHe5CwlMf7yXwNLUtbTce7qC7yHbGVsD31m+eVDz0k25/Zc53wzhoVYLu1vDo
 T6CDbsgIaB/1HZ3+bNF2Z+q17bywCaw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/18/26 11:51 AM, Jagadeesh Kona wrote:
> If MMNoC collapses while the camera titan top GDSC is still enabled,
> MMNoC can get stuck, causing subsequent bandwidth requests also to
> fail. Fix this by explicitly voting for MMNoC bandwidth while the
> camera titan top GDSC is enabled on Qualcomm Kaanapali, SM8550, SM8650 
> and nord platforms.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
> Jagadeesh Kona (8):
>       clk: qcom: camcc-kaanapali: Add MMNoC voting for camera titan top GDSC
>       clk: qcom: camcc-sm8550: Add MMNoC voting for camera titan top GDSC
>       clk: qcom: camcc-sm8650: Add MMNoC voting for camera titan top GDSC
>       clk: qcom: camcc-nord: Add MMNoC voting for camera titan top GDSC
>       arm64: dts: qcom: kaanapali: Add MMNoC interconnects to camcc
>       arm64: dts: qcom: sm8550: Add MMNoC interconnects to camcc
>       arm64: dts: qcom: sm8650: Add MMNoC interconnects to camcc
>       arm64: dts: qcom: nord: Add MMNoC interconnects to camcc

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Please chase down all platforms where this applies, I'm sure
these aren't the only ones

Konrad
