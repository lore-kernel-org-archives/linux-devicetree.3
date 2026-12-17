Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515219;
	b=F61Z2DV3ktDp6E9NZthnTF/ozZ38mhpAUblMd08euamRVi4er6OMkyvsYuEip0eTNQUA
	 001c/1Oy5Xg6Rz7hfuh455IFmZVou2Sb2D+zc4MrHaMSpObPG99DFMCxESllzupju2seF
	 9X7HpVZuOuhzPrXDvWNhcwYxKK3zNZfL4e5HVO3nBxGlrVcIwwiN3oLjrtKcoESqZgIMx
	 DSCtM7stl0PGCgcn+hZIQN+gA3NdhD+lkLi3Zy6WnMSzOVHAVn5KT5bAh/TVQwC3pVq7n
	 4Jv+eUhtueAR6uH+HsmFz9uGunkKM2Ds5jw4i1qLwNKGthF+qseFQnsYY+5a/iF5yLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
	b=5W/PgLDNhUv5cReGEz7/61ncEq2NW1aTaJApy3hOzssKebdlp3CBeqrxIgdC2Cfiy+Ix
	 5BlJvn6ydBbYM3WkKmyiK9N6ipO32RFZnnUsTU43ECjLP8sOwfU9Q2PzMiMJTBmUDVauF
	 65jzZRg0Myc0sYeup2SJ0LjgoGJ5D0WIj7qmV+hZBJMmUARW/0RkGrtyV5Cl38DrE0Pa2
	 K9zgSO2DWa0f+4Vvjq/3fb/fe6MnyjYNx62NfqB+1DUPxq+q9K4Zyr8MhxUuy8dW6FbD2
	 8N2/rv+7K7vvwWPehovqRwxVYq7ssPV6ZP/dK6RiDH9U5XxxcTqXhNi6iFbNIZSynxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anHufddX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eldwnJkU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C087606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C087606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anHufddX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eldwnJkU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQeuD1937824
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:46:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IR2LhO4BbSL3GcMIxE97E9F4
	Id0v3a8nvZTUheNf9cA=; b=anHufddXwe55o3SgVOCnS8/lbX6ITBcXW1IXTdlN
	7HxZBMXKQgnncc4RsQMk5ssQ6qbvHSIfzsVddygaD4uOFYprNTL4DiebLY+oyiDZ
	rFd4diUKPR7C4p7zVS/SPvPZYE7T7jhd84/yWbJbGsO3GaAy4Q4qZrCQjWAnqW9f
	8bjcKgyhEfFnb/Oth7Y5CDNySlEnS7erQOQul3zXr79GBshKJn+n8Wntda86zlwy
	NxpkB3F3wsBsRrY6qQ2H/csj3nqN30htynOzsJqdx7O8BTf+uIVo5bjBJRa2qJfS
	QJ1dqhfx+HJu+6KKx1AIERcMyxBoajAfrkVuHO2z/+SluQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsuj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:46:57 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f040f23d0dso241653e0c.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515217; x=1798120017; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
        b=eldwnJkUEi/ABy+acPvyWt7aGzcdyiDHHGwUD7sNX54E1gZfhlFGCE8U9B8Tq9I38K
         xSrjJXLd7PCTq7OD7P2wmwHSDJzrnVSvMcFB3boDjxNICx2mnSC9rP0pC+mLmvn39yj8
         kYk/awEulWhJJw7t7PuZ75puWp/NVh4ASwPQvdoAHUiXIMxD364PkgQsSXNjjHmRONXH
         floddYZMv6hNIJDaDA9nFp8O2bk8L6Ogo7pQ4u19gGOGMgrcd16iHtZhrYg4SMzHZsjZ
         aXCW2lCe97mXxF+DKbmRedVaz4CHpeaOAwbGAXcVFbULrbkMknRF6rochc2jrHAVjcGR
         4R6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515217; x=1798120017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
        b=LwBCSIy5CeKsMVioCbsFymgevoEuOUTwy8vsiOt9sPMthNCbWsoSZqtmSKguSGqDCT
         YMkAI54bpgvZPlI/JdFx1w5LXISXdAr3dXC2IzwbWWXPnXnGOLTEW1pcYAN3jeTd7HKI
         I6AP3tkXJJEn0u5iqyFD5dufvQrjm2zBcME+di5coLhSGoiF7HnFxphscVnSAi4Y87af
         +erlVwjnSP3FjzlEHJ9EtHjP2NMDEyKygGwraz+BW0b6EgyaqhtwDCup3U2B9fM9vyvl
         kJE8FRwZYwjTwF4b72vqLtOd+99IjGSYjk/TSlikIsr6lzPjfpBdlEitbFRgIA2m2l6W
         QfZg==
X-Forwarded-Encrypted: i=1; AL+hErHtfLjn+uAUMihYtyT4Zw5/dAnAJ9CsIe9PgKz1Hz6jyod5LMuCAq2kHvfHmTN3ZkMiqQjI8tNfoqTb@vger.kernel.org
X-Gm-Message-State: AB4q+uEXNDYLBN+2M7mP5BY6dxORPOIi/yisMIp4L4wCYbtdfYj3lXaJ
	58MbJtLiXbkaqV8GlKMyUP5+VKAokOMQvb9TELf5hkOX0Wph3fh0T7yqGSzARAtxwCkD+AL0t2j
	PEQrO5bho082E0eqajZ4i2zE77c1PbThHXUPEJHjxnQS2T3drXW5nYw8hD1S91qDy
X-Gm-Gg: AZFdTZdkFSQyGw7cY/eqg3m+X9Pmdf7LHH08yZY5aWnYgSPOWh9bxJhpcPOscWOYs2A
	c3p+7rQBt63HgRTHj27nOOmIMZIZDZJRSC2CyWJoFFF5xmuIfxUyWqnsvNkGMf27pPX7r0sWYU8
	358PCoT/73RIYfCnDfs0Env4O3bXRyqBumDg6PDteXA9EZNKqgoUtTOss2W5dX099FpMGY0IOlY
	2nwSfV/E5eaQ5gEmy/zAycyX+4ARNU0I3Woh9mravcQyWsMrh8b36WBaQAyuv9vDIxu+OTFND7I
	Y+5xEky0p9TRW5Amw44Dm0ow31noU8tLnlVpYpzURvObTX6ZJI3i/uE7HoqYDuiMd5TfNyn6E24
	UW6dWzlktwbAvuQTIPhmT6mHX9G0jzbpFYqQaMseyAXZ9OGwjGL+I6KJ9wkYaluJcsE0rGwOGsl
	Fi
X-Received: by 2002:a05:6122:885:b0:5f1:a8e8:8d37 with SMTP id 71dfb90a1353d-5f1bfb6b13fmr508602e0c.14.1797515217234;
        Thu, 17 Dec 2026 05:46:57 -0800 (PST)
X-Received: by 2002:a05:6122:885:b0:5f1:a8e8:8d37 with SMTP id 71dfb90a1353d-5f1bfb6b13fmr508529e0c.14.1797515216588;
        Thu, 17 Dec 2026 05:46:56 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm13067555f8f.22.2026.12.17.05.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:46:55 -0800 (PST)
Date: Thu, 17 Dec 2026 15:46:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 08/12] clk: qcom: gxclkctl-kaanapali: Add support for Seca
Message-ID: <kw67up76m4ue2co3254wotfo5vwfq7qsod77zojhfdlnebukv3@klpqmjbpfprj>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23e7d2 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=d0-ro9qWe17rWg8CTgsA:9 a=CjuIK1q_8ugA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: cAJQzkCqAtUDer5NxPN_51QEEoheyQU8
X-Proofpoint-GUID: cAJQzkCqAtUDer5NxPN_51QEEoheyQU8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX+4WuXQlDArLa
 Dvi6oJCCLVTDJ6KDFTsM6IoJg4A7hiyKKnmK3XHO3st+54zZ2dltbKyXa+Ij47eB5wzbEpAmjhR
 oEzW1t/hSTxoGb+/hWHRmua/yzPfn9m3v7NOW0hkT9N3bRb2Vq7R/63OMMFHlwctWessIf07tRn
 9EAgS/WrgsVGGt+XNh5KF+CdYbzNxz2I37EGZFOxQR5pwbLyg6n9wJbCiqRCP/nirdOPOCS11dw
 ewM6Clr1hz6oI9hbiDWSGUD4AmvrUjs8Ae7hrdeMTuewITVF7eVOb7bAWsPzhQwv0TzyTgeCk9b
 EIzlMg8EyTVmXmD+vXmVc70JCSMHYYxd0TkOMf7VoRpmO1eU9eBeHX3v2BgeYH6/LLmW1z4QcCQ
 eXJxFi8TfkSawHtwfMVa4CIGh4aYW1MUmhUg6S2Gmge46sdOZGfrba2CZdXP3ECDqvZ1qdAvKXf
 oPOJZtbB9dwWkhsmfOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX2wP0gIUA87/K
 qc5rH5Tqy8O40BSZvJQmZiQgbRe5fOao7APgQ9bi9JUV41pOkkX/kvGD8QLmKOIKMjfchLMFaP9
 k6JGGW5Lq11hd4gWWPVYBXdDzBCCdO4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054

On 26-12-17 09:26:10, Taniya Das wrote:
> The graphics GX power domain controller on the Qualcomm Seca SoC is
> register compatible with the Kaanapali GX power domain controller and
> exposes only the GX GDSC, with no SoC-specific differences. Add the
> Seca compatible to the match table so the shared driver binds to it.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
