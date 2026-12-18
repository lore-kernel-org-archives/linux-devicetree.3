Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585013;
	b=RkMIjYjCjSOD/bh4PyjWewKFURB7Yc/PuNVfKz4NWoRLX4PzbnURWg834bVM2/fT0Sc7
	 M79Gp1IFUldVDYQhd4WdKbeoQysmutrNlidJog62UaTwracc9nC+7Ffs6eh7hAWjhtZMa
	 DJNSCzpWfEUoCwz0Xsjw+SA91tEwFYK8IIE2eXXhk/uAPkecHbkHH+/lDJeNyOjdhuZ2o
	 Se6i9bWBFYtn+l5G6JHFvLwhqrw2lnvK9y5f4KPrWyutYV8abNHjkGSljL1H6m7BfA7ig
	 EMtseLlKRx4Kx11ghhw5gkcVW3Df/H5dPxUPwFb69kcGcZloCT3gh50Gm8sNK1PxRMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j83JJbB6ObSTNPoEE3JjMCiDXgyXW6zrL+MLvjiTQ78=;
	b=mUulrmb8HMORVxJ1pIJxzM37de0yNf3moxAyZFmmLaskDxzu5B0Ve0KQhi+Kd8b3se3v
	 Eu5gFu6qO8yWfF+6wfckkTtILadI+P3Bt/PjUdpJ3RY70s2igwe4wJJ7akJ60/jWpISKO
	 hLoxOR4OF9EIECJqLzPCtFvSDhFY/lv9Kdxm8mkYqHaNn9XlubSlyirIEGAPiBkSiHVmI
	 ydrhX3Em6uLcQYf1otzQ4/nGO6A6oxmLM6/E7cJQKFl1pPFu9wQREAV2zHY5/w0TBdZzH
	 WL2RK2DsWzjcGqn18/PC2PTkDBclkWbUqZzueOclwo9ZZyfr4+DP0kOFOR2aDnLHGzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9kL5L1C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhSF539Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FFA606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FFA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9kL5L1C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhSF539Z
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q4dP3189068
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:10:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=j83JJbB6ObSTNPoEE3JjMCiD
	XgyXW6zrL+MLvjiTQ78=; b=J9kL5L1C+tToo2fmnsebAnX/CtUCqhOm+3z9uld5
	OY1+sT6QMtXvol2ZKPVnan1MihyBXm3MF2C6IlZJO3PCawfMYq4v87UbBJLkJPhi
	qMX3r66vZTqwiK1oDeFggPLTj8/U9x+1uVJfaBZeo3Y9w4vGdouFEoAmPR8MSBLv
	dAklRgm00KBNVCOYsSA3RabSV5A0xEGNZm49B5YnPTtRE44dQGzWEpJvLcegwN7J
	QV3fdxI/4x+22xPzd+lYUSCa3v+VvmQy69YOxdKwhyszRIhwhpaN7gB2CKT6U6Yi
	K7hXfcQ7DdZKMmBNQRqQloU8ShIgCFYeM92dwv66UM3Lsw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313egh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:10:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so332956285a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585012; x=1798189812; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j83JJbB6ObSTNPoEE3JjMCiDXgyXW6zrL+MLvjiTQ78=;
        b=XhSF539ZFvqDCldwlv3QtXQuaVvHAuGjOoMnGSV2MvUbB5ZgaPqpO3ybfOEgBqcsvX
         9cftCoGv9JeIFe6oQNMbpMRGpnkXl38Mj8NfPDqHakGlbKFV5WlPGjjO2H/YDv4ZSdGE
         H+ELUNVCTRgFbKpK/r/RPykDYkJerG/Z52cVFcqlQtTwHOAknCOTBVJRufFhEnSm+lYs
         7lmojYmlIzco35GyItEC57+IDyfVvBvQ3M6Gi7iZWlmCJ5zdsb5bq7ag+xqtqqOAVNwM
         QJLsHvrY472J2MUEvnQ1LdiF2O5eq8PiJ/DqqI0zS+FJ3+0Kig9dn/pzeZQN6NzfybcX
         ogzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585012; x=1798189812;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j83JJbB6ObSTNPoEE3JjMCiDXgyXW6zrL+MLvjiTQ78=;
        b=ipz+p9cTdTNzMs7EzJ7bsX5H2qYC44M5eGU/uIN1e6UngFtaxieCJ0GLjgrc0AboYz
         kKklO1+EU6YtNw+Mgc5RxtMA0Rdz2juffg5VZ8zobLYvgHd9ZqFtRKoh6+Ti1OvvGTzh
         xmr21RMXIlaNEy0O1bBWjtGjBa1pHOwLV668mpnDF/cX/pGF9btc47AHTTodlqScSSLL
         WITB9Q9Z7hWAeNsG/9uFuGOoNMh3xGU/P3WWmlHCQ3nSTcY397bYTxr+x6sSoy0V7bRL
         fLZlAhgtNbzg9iCq3JELL/6r3Mok+YtMitFF7lYhLu5eeuEQFpOOAuhaTWr1HAdPCT6b
         mEHg==
X-Forwarded-Encrypted: i=1; AL+hErEiZwhwyzougjswoS3G8dctiqV34NMRqd0pdE42daX6m59RDyKxGPLWoyso4zDfUlYXCJjyF1ITIktF@vger.kernel.org
X-Gm-Message-State: AB4q+uGqnqWm5yUjA68gMjOSLv+IT8h0g48J4cW1p1IJMaisasafqnTL
	AqiB2ud64CDkg7/e7qMYVQk7Z7pyqu/BMTqCoT6Q/W0upChcJlwTe2L4hC8fcAww6Ic8yaFQk0M
	eMypj/ReaZlq6QaKQty/4iQvZlVfrCjamXKY8cb9hXokp4MF3X44Mt3p5u7ZKPkTb
X-Gm-Gg: AZFdTZedFzwmY/5iREopo49xM0DdL6V+8FMfd/MXEPkXmpyLLuG01HcbTkb75HhyuMs
	/IKv194cT4D12Sctw6qqVWSQrRKW+LMlgi+VhjRBF7P0cdHzUlsCohRysQd3cloKFZPFlwoNIkD
	HaUeGenpnwPcsIpQaF5Z0Pio+k9WYaQ3B83JtommRisFPJcTEW386RnfRaqVRwtUfGNmrOEs/AO
	SQp0YdAMcDkbv42Yljb93m8nQnd631EgcNazMaoUqwt8nSxwPdmZIps9K/uLgdxexIgc1GE4lou
	zCUoJkd//qUI11yHFfFxpzuIVGWn764QBfN0b9GcdUfoWHAjjm2vfvo0F907qhRkDef6EyrpXHL
	WzNXn+qfonGFzHbe+hdgcOlfD08eJCgMY80gfV63cpQKGc4yJyRvWkgD4ODS8gV1nTfX5iWibGQ
	g=
X-Received: by 2002:a05:620a:1a1b:b0:947:7857:bb73 with SMTP id af79cd13be357-9504e48e14emr314677185a.63.1797585011754;
        Fri, 18 Dec 2026 01:10:11 -0800 (PST)
X-Received: by 2002:a05:620a:1a1b:b0:947:7857:bb73 with SMTP id af79cd13be357-9504e48e14emr314669085a.63.1797585010807;
        Fri, 18 Dec 2026 01:10:10 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm31476195e9.0.2026.12.18.01.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:10:09 -0800 (PST)
Date: Fri, 18 Dec 2026 11:10:07 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/5] clk: qcom: Add Global Clock controller (GCC)
 driver for Camano
Message-ID: <ywr7eu4cgjsfstjijkjpcn25reuv3jf2gfgi5uezhkimyurzsb@uktylbovbuo7>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX+ORQ6MRqmR3X
 4oK6Z+p7MwEondyW5GfGIrxK2soQp3Ki8PkQnw2z+nnYKQcVXpnSYr+pCowSIBrCBwMwwMExzPE
 xg73p9nL301FNdLsM6qIOdt5sRGJ3XI=
X-Proofpoint-GUID: 7dFwgtCjJQDo-sxNb7KtMsIc7UENhhiu
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24f874 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ldRzbze1mITh1Iw104YA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXy8NfwreDOppE
 jbpv3+x8NTbBtzkhkBGId7FTOhxnE6YnnxurEA5wX+gRA8Fxcez67YH1FAx3ARnoBaAC2ea7x7B
 ER+toVibCe13ZdRESRSdVT/meeUAhltSMeNKII3UELa7NUeyR5s/RY6DaPH3Q69PdJRZonVPfF+
 /kels4/K8nE1bVYUUQySCaZcY+AVOxj1n4jc5RkWUw5xVHKJiTSYRcRmZPIrhCwvO39ewo3ADhK
 Zr6Hol38Hms3/TpijVBaU1agqLWkrY3iR6Aw2Ez2KTdM3yAPAnLrlIgVosjUvEmZZGoJUZEQNWS
 dvy9gaI//UMHSF/saefYWv/bGbScUachzCsZNWSbr7DAKS04zTRkAgL3j833VCh7SCW7XT8j4Fo
 Ax2AZACdx77HwWKf0m/oV/ej5jXHQrfHb/Gen+fHT+5FHFKV5hLEhGVV3U7oNq3YxZq6IvzYbo8
 c+jxcP9609Cci4VEijQ==
X-Proofpoint-ORIG-GUID: 7dFwgtCjJQDo-sxNb7KtMsIc7UENhhiu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

On 26-12-18 08:43:46, Aditya Choudhury wrote:
> Add support for the global clock controller found on Camano (e.g. SM7550)
> based devices.
> 
> The PCIe GDSCs are not verified, as the only Camano device available for
> testing has no PCIe.

Values are correct, according to internal doc. So you can drop this line
from the commit message.

> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

With the above line dropped, it looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
