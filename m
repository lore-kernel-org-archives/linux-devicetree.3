Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857347;
	b=QnxC32vQS6RUtFBXfMoclyf5tiewzl9cjKjbEXkCxW2MLlg/MKWgE+Fo/M7lonv2njvX
	 1xBI2gELlrhuPJc3mn6rkLwdWra04lHtzQxGnTunuIf62Ug9Q3FI9cRpnzqMGMPrWjwLS
	 p0hPchs6vrHX9FOiPDoXh+n0241lUhUVWP98wJpETuRao4FbnCZj3E03rT0rJ1fis1sA9
	 cMEo6MNFz5zKVd3NpJY6Ra8HZqYOmc7G69Yv6IZy4ocYIix5n2oiYMSmOoGb6XfAOV1Om
	 GXtwsSrJYDq0N/XubJ9ff5beMnT0P9nqh/STiKMjVifdyd2nabZKIMPL0IKflniJNZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=;
	b=3cdQOiM5DhhtbMGoHzSYH1NA0Gxm5kEAfQHf9OjytsxB8U6AGatdKvcUUBvZ0MC2g9Zx
	 iLkk0pCxs+e2s6ZlHiAqUMJQJSCgXuUHSCF3rUxx4wvoTnA0UDAIx2k7c93zVIxqvMoIo
	 KsyxT2JLBIlG9aHJybD5EjCiJj7yqf0fHmyE831ZgFO0ymh+wx3zOCFTWZDPIZrAzyAwR
	 ge2Yki2+uIiIkUhtU1k9pyT2Y5tk9EfjkyyBFEUoLFWteAcelGnYruEg0k/Xu45KRO/lI
	 DfWC6m+bJPBZMtFzAS0E64O50/jL4duAQDJYNp14zFnLUkH6Y7oC79BY4ZzK5bqwH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yn+MMDSO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpR95lxb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2D3606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2D3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yn+MMDSO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpR95lxb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVErm4068350
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:49:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=; b=Yn+MMDSOt5bYClp8
	r8d2cx8O8XN+ERcPlTHvU33lGsyNPVE6Yvxns1chQ1AhEVTpfcxbo+WMvF/OD5b7
	O/CZJaFRtEWeo7vlZ+G0dLv2ManwndIHgK2ifIW2OMQdfde8KKlphM4xOMxus87e
	9hMHsVceoGQ92YJkvf5UV7+fxRZWkopIJ4/dKMzCvVccDk5Cb9wagXTUc+WqH6sE
	7sU9Ev2YY4kn4NyKpW1F2LTkFg5jcHg8RgltKJ5U72H35mnqtps5Yss8IHrmMUKj
	ToB/Z04EMXYUOMdlMlS5u5NuieS83K5j/4iytH51TOae3jne2psCMXRv/thUgTJt
	FpxENw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6sbf2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:49:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9537116a6dfso42398685a.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797857345; x=1798462145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=;
        b=OpR95lxb/GX4AZfbtXs3w6M559HD5cmeGcdqw8SvUZiYz53+As/ifu8O7Ym8heVqPk
         zFIE1w8qHymMLFoFkoZNH+VJQX1L/h1CviqoSDw3BxGvZjok93NlXFB+RahjN7E96S9N
         lH2kShiq7m8SyW/zNKDe9pXHpTVcNzBj0ZAhbIKff07yzcuLEV1Wh1eQvmqQCuUBI+KV
         CAzpYo0vmCsxsD9ldNa7oc7OOtkt+/YcN/yK4gZqCMN1tIxkO9uWJetA75AO+XEJvxcE
         zH5yPL59NM1MkjxPcvhzK/PE/K8m4/gMJjAX4ZsdRX72Mq6f50VjKa+ndvKGRcv81Ce4
         hXDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857345; x=1798462145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=;
        b=XhNQUe2SCkKl+WYGQB+Hpfy2U5tZPn3xQTq26968W+sNMeiUg74FnB+ka/fqf8w1qr
         pHI/6ez7hh3jXzdmPRbYjCChTlXqv4TuDJOHj8dLJF2ycYe8nOXqh0LYmG0ZKS87XHSQ
         STLUzb/K64URXXQbl00BOqo7ofhZbL+1f8xgnzDuCjaFsS69broVocq39+hTQtiIaQLK
         5Sc4ogOnE0EfVOh92XLSso6wNNh0ksGHJ/MX00O7TY0cWHbKM3Z6os9JCheFOIbVgOdj
         Tn7rlYukGlat581vVq3C7uEgaJzGKoNpnr8PzB9js6rt9kmU1IyG9ykqra7GefjkyFwz
         qg3Q==
X-Forwarded-Encrypted: i=1; AL+hErFL90AofawBnVxRzB+dpvAIcZoB6j/wVZ+RAb45Un8Ri3nNz+Glxzcfix5BD7LbjihK8v/OceK/lrLd@vger.kernel.org
X-Gm-Message-State: AB4q+uEB8u3+bojd6lwjAR1sHnOLwuJzmFEthTN8F3UF8juuQTzhFYk8
	cg0mryTXdXCMSDgKJ1lA9H5iCz98NkSWpEDn7ekAlyJma+KunXQqgJock48K0GNQGGJSDoVnuSF
	h1L6dpjSguLueLzbISKIq8hwaCb06PQxH/ZpmQH7aIOiXVylxjihy5GGvMpVUIM90
X-Gm-Gg: AZFdTZf83ZS+it3b9W2zfx/mnAQEwYsveS2LW7XxjUUOB8Om82sy0rDmaYJSQRQgWOK
	Yhq0/lTBBGm/n3fsEaQ9YXjLkDi0L0KiPCCGk+huTYp2eWq0eB+ez+8YvaPRVVo8Svo7RZWeqC+
	6P/NDB4XN1nk0jXtdCD9pAJDrjC2S0SUwMxH4b7DQtdMQNTjAgaFAAc5ML+ASnQAXcn+W8F4jGF
	eWn/uCg+7Hqe/64hWYFxRbP4muUap+lI37uST065hZ+M5xhxsh8NeDwl6t01ypW6DgGPA5ANKry
	C/HqUuHMYxtO0cVwJX7SAwCzMxKkJGvhTsn4vOxXGYWy5fXjslOBTeErxofGB0VN7gaEgL2qD73
	YPcJ1LXF9pfGq44JyyzxyUMsm14bS4LZGQCPseYrQPXdcn7Iqel/yAUj2h8A4+dOUF2UhtqQ3DH
	KVuUTkKg==
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr1180840185a.6.1797857344824;
        Mon, 21 Dec 2026 04:49:04 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr1180833485a.6.1797857344223;
        Mon, 21 Dec 2026 04:49:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm171862966b.17.2026.12.21.04.49.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:49:03 -0800 (PST)
Message-ID: <0d50b692-b558-414b-90bd-c91538eb6302@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:49:00 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234:
 Enable UFS
To: takanashi-tetsuya <isenasakujp@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
 <20261219223238.1640076-2-isenasakujp@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219223238.1640076-2-isenasakujp@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX6B3xrqFAm31n
 IvkdbkpNkZLQeh6oRVBR6BYSrkN+d3bDGr8ffHhjjIE3i2OHmcrGnlcvYwZcBGFvoNtjFOWhvIR
 pp1cQXFaHvMiU9KkuIuSYOZEctSPOf4=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b292041 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=TEyR6e_Qo5Gj9iczsxYA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: AXEPeC1vmBM6mmiWH2_OHssDkjIDsinU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX0eF8xLpuFIPe
 pw1W4q2qvLrYC9ii1HIEE7k1ygahSWkBrzV6d6dXOgWk5BsGLdLN0yB263ZxPjX2bG4gC7K4qIO
 1tkW+a0Q6VAO5efwz79CBFI1CClnHFEebemoLFSMjNHy/FrfL+YfDFVuUP43pxvUjQhc/9NlehH
 zFozgTfT8DRWOXihrwQczMtLjxAAo8ojZC/RJu6dMcin+Q6MpTOPYDYLsQSHKVyIBGs6kFczBLu
 OnTrb2tauK3PKkWMS79izHa83L8VsaBnah8Mf9LDTl9oZYvErQxbek3FH8dsSTgKV8NMdS8hZ+p
 UJ15Vw0YaPtmJo+RD7z7DKd7HSw3GcywVt6gTE+0XPphHFKaFUbw6R0R5XFHxTJBG0C6H4XP9Ol
 lN35boU+UjJUGPyG7DrYsIa0DeMtAZMDtBeTwQCaUmiyQaDR0rDGY2xRTVwbpNWBTvlFC6ojWS6
 rf7OG+kdWZIWQzVe0xg==
X-Proofpoint-GUID: AXEPeC1vmBM6mmiWH2_OHssDkjIDsinU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/19/26 11:32 PM, takanashi-tetsuya wrote:
> Enable the UFS host and PHY so that Linux can access the internal
> storage of the Xperia 1 V. Connect the active-low reset to GPIO 210
> and describe the supplies, including L3G for the reference clock as
> on the SM8550 QRD.
> 
> The Sony device tree on the XQ-DQ72 limits both RX and TX to HS-G4.
> Use the common gear limit to match that configuration.
> 
> OpenAI Codex helped port the DTS changes and draft this message.

This paragraph should go under the --- line, so that it's not
part of the git log

for the change:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
