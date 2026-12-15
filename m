Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326289;
	b=p42PrhXYjBhoUqXShMzXRu6at+Bn5Iie02tsgtAejfdzIMAlJeiF/HUWe6MpMC/5LHHv
	 /J7XV5yOgKDEYwMrw+ptPJ5gP7YWAskymcZPBoZdlkUb1uArAgh0DO0lzkqmIzPUBciaA
	 PLDdCGUi4CjqQdmmcwy6QTw1IrXQy5alFqxGQQTOq0+dW/GLlBu7QtEb77n4H3p+UxNvf
	 rZ9YRknKDjzD3Puoanmw+T+tayDrCb+z7lPimIi8+w+SXD50zIjyczrfrSt/oKFmqBMGr
	 JGWUTYMGHYMk72mn31hUKqZQb4bTdwkRAbVf6vZtHcDLyYM2PQBxvN/On0LN3A+1MCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=;
	b=e5ObkhBJo4XPinatJ+oJoc9xNDrigZUsqrRDtntqTrEHaUgvbbPUVzno5Do4fxIKdGDT
	 vk5uBugFtQiByKNEPKTBBlWUh7YFati6Nhac0j7oeWmmoeUFCd6B9Fxcqt6cViISz0AZe
	 5LJhyeBelQuTNU5GUR8R+SNJwS9hc1PUjJ8P9tMaEzrOC+mNNzaRRb/IKK4OD6VzafTOK
	 +pu8fOsdpgPgjUj2h4dX1u5ZOoosIwXyUBRLzG3OLeOqqeKhRFRFVQhhuoN/NdwOTzike
	 AsAbT52/JoR1Wmz4mltatLZ6Ut9hfYWHeJtyNGtZpyKvg4x4E5pZB7VkMDBrl5wC7fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PNV7QvzP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAg7Hite;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83063606A33A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83063606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PNV7QvzP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAg7Hite
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cqGC3917663
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:17:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=; b=PNV7QvzPMlbkN8BA
	N+XkaNKL+rAR9AHbhWx6zHqvYLUYBMtRK5tQUqAPfL3BNQcA/0PuUtXmUzSyBRQs
	cN5AopwvKt1tTQ4Lpl2Wye5I6FokMTdNCbRz/m8LmEQF+f+t08rHUEQqBnPmNrJR
	ZRflvY3bJSh3JPQwGPHbjmGK888/WNiLnK9KDDXWZqXWCKn3rdFEeNSdUnIXKl2D
	38D/Ts8ljAy/a5DQznK0AUiVisJ1TBtATPu1x3styhq3tIuPXt8+A5yhn9JNxQUl
	LqQHas7EI/dBj7HHnfm6+h+AFzcyXESAfA8kQvNYrxuP5B7fBXO+fYHmBpgH/6P7
	dmzN7A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrecu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:17:59 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56033a7dc23so425351cf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326279; x=1797931079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=;
        b=QAg7Hitet5ASBMOcbiyz1yNr6KNIG3pda5WA8Z/g/7CFs7b2HLxtOtPzqvTspIBc+h
         Ek3zZl9ZNWuuymZE96ZoL+DxXNdQenIXdbMwhVcQyzQNRfnAOQRD6hnRVMlChodfspKU
         sik+NY/yB4J6BGmssmKMwaRYX3mGTuDKYVpTo3Wwl2QD9/lGeJzy7ZfcVaSvEgd3LdoN
         dXH+XI7wxyFTBPXJMTnJ/M4xzqPvJRAbfq272xqewebZARRw1DVDHDluVp3Y/DRaL0Xu
         zHFIf9zrwOCxl4ueFSmX+ccstKwdxO58eJFnvbMfm7TXk8LnTRV6kwgoNP/JRx0I8icO
         J1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326279; x=1797931079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=;
        b=bx9WVST6/YVP8YeYhad+di5lOLaXGiZbRIF2aT4sFDY83UJnF80jXude2FJLHScZXf
         A4x/coTIlMb7XHXN8A15J6i8yhAfxKN/8c7dp1w25bdXsCQGXlRBkfd2dos6W9CPTLEa
         ySSlBW0OyBfuIAl5BKRbtmQ4R2aDzks7jXNCR5nDwWdAIzDHNTln6X/tTHQqs2Zg/wxP
         /1orBu6hYqLPm0H/FbU/FkV5X+jw1U24L3yflAkJ9DBqiVG75W7ZpxRNrFMPASUZrNfL
         UoDc/V0A5ZrtFA0tf2Y5X4oZt2su7svFvHJXnoZuo1iBM+z9s+jSL7Ss+C6+tIy7/2pn
         JouA==
X-Forwarded-Encrypted: i=1; AL+hErFK9UZ9d5F7rtlupKLUT8Tdt11DhND0ahrsohsPctidFtnm1OjofNKZ0ZeeKF/UoBCFYqAXkmzu30kX@vger.kernel.org
X-Gm-Message-State: APuU4Z9WmQUzSg+KcSUqVKCQ6TYVU52E8FfdXYLED4j0kpi5N8QCbDlP
	zKirU3QwEK5HJysu+sESC/8MTjhnA9QNMJms2WjBemI9PGc73W2W7G16ybxb3zazdAn/jq4gJgn
	da6qEnaSRCzmKwwJKJQSEUWRgQ3DBXLe7vf+DvGTujGEo3mJrbh/gdp7dQAOJSOJwCG9ekfBj
X-Gm-Gg: AZFdTZft6SK1CRcStqQIcQvT135jXoZWLPf/W20ZQpXIrbemn/BcYsNYyR9dV8FfjIB
	i+nq8AQD8T54s2/r0JKTpiQ2wgX+kfBD6iTUIyIsK9QR3p1eofZIfGqNPnGgVNZXaDM4bkwF+3s
	FolKGl6kStzde/asXjwyGDwM3HCC8HKJE4AmhucLZuFvg1XC6kR9WdFIBJ82E4bqGkCHi25eZ9/
	3VDf2j1FQcldOGp7WGfPIbVU4D0E66XJX63K6gTzGKWVzzfXI5zh6Nx1vH+1NoK+fkdLTuZJzwW
	29dv6hvdYm++UtBqy8pAHGLNWIWGZ71uxHdjpGao3o7jDvnQab0LQFHCCXLvKh9waBrd2tSyoJU
	nEnCXGnvgkVKDCiCcy5PS2OMXWotMjxb+ftF2zz6ykTzzO8Woe62y/fJ6vqkXsZAMhog0abo=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr259303541cf.0.1797326278611;
        Tue, 15 Dec 2026 01:17:58 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr259303371cf.0.1797326278248;
        Tue, 15 Dec 2026 01:17:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm35420266b.38.2026.12.15.01.17.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:17:57 -0800 (PST)
Message-ID: <c77b1a72-ef21-4b8d-9f8c-e1ba91dbca54@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:17:55 +0100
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
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sdm845-google-crosshatch: Add
 touchscreen support
To: marco.mattiolo@runbox.com, Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
 <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: cBSSKyP8yPmxwdFLq-MQJIMJMmXZoImg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXxi1yr+UTUoif
 nzazdXVSrfssGPRJ16LJphcGo1xthuli23u9Qee6GlJ99254hvVzzN5hQ4XCR5bfWjauKxRFhuT
 zAghl3OXGSE8Xjgp2XewCZtfFKpCVic=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2105c7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7DrQrguiAAAA:8 a=EUspDBNiAAAA:8 a=p4HHUup9k92wg9ds5yoA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=5p0t1moz68ydotlU2Z85:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX4OR0HCYvbdPQ
 tYd+EbYVqlveiv2l+nZs6Jh1ujdl89W1YA490TPItIKy66azOM+T8pfEhY69rRN6ccxhSNGdHy1
 I2MF+G0PSpNTQpDzgKfnuQjWzHf3AniAqSnPEWriv85V8wULm7O0huGkbiJmH763ruEwZFk7my3
 fQ3HdK4C0AfnFSF7YVtdh8MMYl7gTIpfMSZ7d+YY+bXuLYWvULaduQNjUor2dhpCt5/JAzHCL2w
 Wmex+Hsnx2HhpyCaNF/8lYNrtoELbS+J+c2fh6IGb4ioH0lTgT2+SY0gWdttKDNm19DEcb/XY0B
 Mo2IB98wLg3pT8LhRquKyPihWR+o7i9FtrFoBoSRqyQRODF2swQFYQf/AgyTHIL//ZZGACB5Okk
 zrs2IGz0KJXQMcYmOtO/Drw+5xe798/lmnIQaKVMKYr31x3Wv4E3P+DiBlubceshjjptgk3abos
 0QXCtZA37kzcrpTKCfg==
X-Proofpoint-ORIG-GUID: cBSSKyP8yPmxwdFLq-MQJIMJMmXZoImg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036

On 12/12/26 7:23 PM, Marco Mattiolo via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@runbox.com>
> 
> Add support for the Samsung S6SY761X touchscreen controller connected
> on I2C bus.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
