Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986126;
	b=V4FXw+yy5Xxeqqy01ESn/qmfnV0WSAM6Ei0wtCeN1TazzBpsjxx8ezGbGPYdKCJUGUwz
	 3LO/RWkP2xJroaMWxBZ+BN3wBeIZX042GVAsAlzCsYKLD8chi9tNPse3ZIDdPov/+dVwb
	 0TDbPDV29VgIqQNzen/6YuEm/nu286I4OqvF3ZZCFt3GvYCejSL6knrpuEaeLKWs6EH/H
	 4OuBM5mhKYNLykyMtiIU6lhWSfM1Q0CK5gG8TKKVjLJJGIzPvZakbDfz9XOovyyDYrpIk
	 Y1umh1c2jBY7Gc4qoUKstKLgUrkTyhonhF9cU1bfoxWhoJoXT9SifEL6UyPpV3TeMSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986126;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9NUQHp1pdeqKjyNyNQg1AV1hms8kFO/qd+8W2SvAYj4=;
	b=fAXio7Fod3XBeClliM2f+0bSsTYuooK9haIRI8M9lswDZC4SExvR8e8e5c6klLQlvMKW
	 wsKQTes0Hw5mN98LKq1Qb7ChdSwaXFK6uWYpMsZ3GveqNIjfpPoIx8uAAJRt06m+2ezLF
	 wnxNdfjxTbsM9n/6xsS3HriKxK1dns6IuOk9trvayiGQF/2zo/tmkeRasNzmtmBcXdvBu
	 1T/4cjFw7D5ZrVxQWrRWKIuun08jaEku8E++odztJQ6ZMfZ+xdgWNQuNf6WnVJ7A2WjIS
	 +gslIJaQ5m2QIAwJUR+MeNQy/y0BVQWaQvK0v2rbuPRv3BtZbmcOdB7J5fO2kQtypHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlGcUlzf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNnD2x6J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71644606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71644606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlGcUlzf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNnD2x6J
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYWv2956638
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:48:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9NUQHp1pdeqKjyNyNQg1AV1hms8kFO/qd+8W2SvAYj4=; b=hlGcUlzf5lT0AZ9W
	Cjmxrf91sUGzLpVFdyvBvO9ABHBpq/3Yc3OSD6573qfim/VFjIzqmh/+lqofTExt
	sby7dt1p86jB1Ty/CIw8Zb62jFVaNHkVl6pRTmajNG4+esvAoch2jveWVCptBkvF
	gIQrKr5e+EvchcH2WcwFZATq5LYAqMbllO6K/pNvn9sAyKHNAB/5q2aiiRvgrvZj
	zp4+4bkM+IH6bVvZyseYhJ1JL4RkhpN1Kq3806iYOlgEliRJv2Qv43TJsx8Wc/38
	bKAdFvhib5vmaK7DtnBBotD50cfwKupx/aPrc9f9M47SEoiLsAvsSCasEv45jzkE
	LcleSg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2n77-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:48:45 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923d08a0c21so930556d6.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986125; x=1797590925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NUQHp1pdeqKjyNyNQg1AV1hms8kFO/qd+8W2SvAYj4=;
        b=VNnD2x6JEOFOo+/syWfQyd6QVRBlcc/o8nviJ17TOBh7H4ltT9bkpZsEa9kjLo9HUB
         YvJpiFbRfJbYIx5pG7IYfQd+edIYz/a5UbrCHUp0goNJkfx+r8E8aIbmecD06ogocxWv
         MnY4VINa78/dbJKD+lgyXxCSPoSnGVQAcfYSzzzc4IF/yn5Lty0VhxH2L+pr6ipdzw/R
         KeR+/bi1Ad0GdqZACLDAK05S2jh5V5SGwlaF+1NkMo/styfT2Ue0Cu8HhHnQ2wuKSDvz
         TJJ/Hme0a6SEML2vHO6E6INxNIqzh5d3mdWszIbnAU97c+J6+7Tfa2g/i6PhpQBhFwf3
         Y9+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986125; x=1797590925;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NUQHp1pdeqKjyNyNQg1AV1hms8kFO/qd+8W2SvAYj4=;
        b=tTc77z9OudGiu+QT5Ix0nQlUDem+G1Khe1RP+vaIK+kC2r42hyNrOo3PFlaYPxI9fP
         OTPlCH4z2azMPuTtTUB+fy+ozwqyaCJRJEaPjPnXt4GY5UkBNV3KoZ8VhJGO42HU4xR/
         nkZR6iGPRBPPkJcBpPhyovBJ8TszphA+yN987wtJwJDOVLb2pQLjQ2KSILsaP/gtbvE6
         MvD87oyoCxp7hSuFPtVS5a+UL/ej2KGAjRIO8YTNrxv3fOb1Pa4tQ6uzAWnRzjTF6cO0
         dB7p7yJFlp0ODbvkkp9hzEKi3dmoIHBzP7jlQiWaHF23+SGbVG17UcX5w7hJGoDF8+4w
         yVOA==
X-Forwarded-Encrypted: i=1; AL+hErHof6kmjYc9IlNcmOpt7hN0eFRr79Pj87H087+s7SoCqhntX4uLmWBqDt5bm6Sf9sATtg7QdJOML8Ur@vger.kernel.org
X-Gm-Message-State: AB4q+uE5ayrMxuZ0ShWiF7xitHBhg+m4MqIWFCB4bmvTAfRZo1TqH+fU
	LqXSX/4qCxg+96N9d0OUcQcIncudfZw6+q7zderfux+fPbfIAyW3cNu/jl4NjOijzAXNcVqoLuP
	67naRUW+KwDJzWH4fjbwaXE2VJwcJ/19g7Tvf1ITmKLFcYNI0K9yDX3dVUvqemKYT
X-Gm-Gg: AZFdTZdowSG4lFDRVJYQOYqbsS93EfUe1WHzEg548t+BlK/7noAekv+hP3h/z7BL3XW
	EOLg8jN6ZLtVkx086fAD1Jqn0Ac5W5W99Ga96VjeG40xfMgKvDxxeKBhtG5UjkzJ3EdLfQcLIQf
	BDM7hQl28J2OVPzSM6QH4HSleEWc5/2OEAf/aiMdqkzlyrBUh6VggrcdEIDOlVPHaGMGLIOXk+/
	3Aj4GHSnXbcVRnVUUaEuH3rkY09MTdcT8IvhMsjk7gAf3CfcHUZMldWa9RFajiKDMf3LpjBtDVL
	oMIsg7Gj0l7rH8YyNotczqgLIX3Zrqd4l9sh2cHXEUSOyYbkNt1dIAXRqoXCB7JBsMJyJU3vrSt
	+jYDfWo/9bZlSNvIaU6HnZVvLCod5GRc//mGcEy749gpu9y0Ji0gT3bhkof+aGVPhPLKf9dI=
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr42989616d6.0.1796986124645;
        Fri, 11 Dec 2026 02:48:44 -0800 (PST)
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr42989086d6.0.1796986123987;
        Fri, 11 Dec 2026 02:48:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094ff44sm69342666b.26.2026.12.11.02.48.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:48:43 -0800 (PST)
Message-ID: <5cac92e2-0367-4fba-a0bc-befbf5cd5351@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:48:41 +0100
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
Subject: Re: [PATCH] Revert "arm64: dts: qcom: sdm845-lg-judyln: Add display
 panel"
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261209-missing-panel-bindings-v1-1-ee56225bb186@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-missing-panel-bindings-v1-1-ee56225bb186@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX+KkBqBrzyetk
 +dc6sEUdp9RJwK6s3tb2g9poIrcXNOBJcvop0oxb7u07TpSojO916ehONb3m39bhYljXrt3v9wE
 a/VCkNiZ91ie9My0Fwnke9WIxuxtBpN3o8TW7OlxqaT3vkbAO1N6mfT/0ZevZXDf9nz9vxuTwW5
 eP+fMEZEmhy6ML99o3eqSzZJMlIgjpU48r2xZs0rvEIr21P9nEJXWfV3wW9gWX0lITW3Ke/wsPy
 zm7ENoPe4njVW+tjIUdb+Ng9iQgz2TLAXaC1EkxbhVwA1CY91lRClkYB8yHln3pEkM6nQKGNTKk
 ebPVzcA3qblebacBexWjbW6VhBh69E0ekEcksoihZbRsZjT7g9R9lOXjDH6XQkTfHYuO4Q89O8S
 ksGAE10/2FNfLcv7XrnLYzUJdIb26ThMkiuNrf8ADOLVxkLrhXbO5pJbLInCvSoA8JHxv+LwoFL
 tXs5es04eWrmkwWUBhA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd50d cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=9TGfQBrFM4mJAvriqLkA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: f0qE77sTxworKckgyDRbeeDBZbk1QDBA
X-Proofpoint-GUID: f0qE77sTxworKckgyDRbeeDBZbk1QDBA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX7N2OUhNIB4wG
 3AYIASXb3mpl34z1HVVjH/BbEosFRvyM4d49Oa75KHxyiAEdzczOK712RJA6n+KPPQEaev8PrcJ
 CUgeLUy9UJvEN5lk5QUUloQsDbRODPI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

On 12/9/26 7:38 PM, Bjorn Andersson wrote:
> Commit 'c6c66aa3ef33 ("arm64: dts: qcom: sdm845-lg-judyln: Add display
> panel")' enabled the display subsystem and declared a panel for the LG
> G7 ThinQ. But DeviceTree binding and driver never made it in, so this
> commit has been a source of validation warnings, while not providing any
> display.
> 
> This reverts commit c6c66aa3ef33dc3076c6dac64003b29bd9515b58.
> 
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
