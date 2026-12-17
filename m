Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514938;
	b=LLRtloeBWnlFUjlXy/BGAdmOtnifVF+vvKUXyH8GR8H0crtKecIMMIm8JzR73/okQwlP
	 1N9UHjN07+ggIkMICR/v/H5GSBKN4VggCqDYTpKQrsenW9VP5mHrHxnQTnx8ac4IXwaEc
	 cfb0tr820at//ZY0gemN4Yoi0Xpdeygp97vGCu0JvZGETcDvHAJE/yuXoloZounU5EV/3
	 +lAlapkwP6Lhlatymx4/pnWlJ3gcG9iWksdQxk6ToWsZP3/OLikBgkZ+IsaT3u6ASKvGv
	 615boJjaKwHIoBWIPv/M26LNWPmSngClnQeAvabrGFZsQ95URqG8JPUEjUQIwxzb0AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
	b=adQFuSt+h6ya6WYb5LRZRfl/B2oAFJckZFXmc6W/ZrsxUrHqvGmdhVlCFchIOl79vfb1
	 ieCGMQQdGIEJqt6BNO5OL71S9axP7tTetEvczswHqpqpoq1esiKNHJ7UfSthpOrMKZkir
	 ICTxRc7rsubGZCgIJpCjWmQx4TCshnJsP0gYSlhc0ArrykASLTeoCcp9FBwzBJbEmzmoS
	 u3J4CyNsHMNk1eOWq06Abu/q7BkT4PlAk9iUpmd8/jSR62/B2XGPLy7HwaD2tvlnqJl6b
	 oDAS/g1iVDqVvInx5caZ5UdUDbpbIrVTgUJUqdovFz05eos/Gp3Eeh4aqn2bVYeHmdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4VHVNzG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJnPxXXn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EFF606A683
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3EFF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4VHVNzG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJnPxXXn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbNI453565
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:42:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NhQNc+3Z28CYIPPx7BB+k6LP
	fAVFKp6099a9kL6kWp0=; b=G4VHVNzGBnqs1dV1pqG9pCALHi5Cyvj8tuw7qJTW
	hSZkkXyoGYqpYTGayJuOwV8R7nqoM8KNjEb829B5pyLg13NXw9M2alR6VIGH2PTH
	1ZbI9D568q6Vu4HoyD0H3pRsrZQnbpTlT1zcH+yugjhPoyCyklC0gb3/1hDFXJWc
	clEwpE5zlRx3ANrhTaC1p08SeLut78tMfEodq06IIOAkvBdaeepdpCgPLCpOI+m0
	Qq15V4P8SpOqECI6BxqtCiQ0I/WLi6ycghPMBW6MI17/OvqOOwP0l1t5nbFEZWTk
	h+ffcjeQFhSmuLRV7sVVJuKT1jYrYWhqYsfrrGpkZw70dQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2scyr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:42:07 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso21614137.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514927; x=1798119727; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
        b=bJnPxXXnlzfwFcQWdtKu5dTlaOaWzS/SDqQ7gWn2kRTTXZ6glWjH4dIjQnRYirRRe8
         /AfkChKwmkXmQPJgbosdX7vJvHJjUu55Vc+Ox8arARK79bCBDKDWgbeNQihST/hxE0td
         gXxGdz5PFlAVVZPFa2p0sWgMsdaC54GlZqydbbE8XwEAK9wKtDziK0TvyP35Fc/iF9Xu
         313M4eV1C0VRVNr0aGUIi24ehR+HklL3CWhM7eMJRQ6kEdKWdgCwTbBgZwTUvGUqEfnY
         xIE34dIsSPzxkV8C1jaEM2CpTpGFVchTj6h95J2RP+i0ZU61Q6Nl/8nEI0tb795IhFhT
         /Rag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514927; x=1798119727;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
        b=bpTYMmc9OvcIHVzs2zCW/B8aEg+SFbPPP54UdBydR0pKXJWdcLX6h5EL91S4Eoxy/y
         SVDgghTCjNf19sFcW5uFXmAEDldUkmLzjr5ZEjFZE/j5d8Cx/Uxjvx3hRRswBGeL/IRd
         TCD289c5FO6HDOV2P7or5xdBpnb367kDIuPKQucJviDdiaDt9ZtgOxduICN5d8O5DjgM
         CzOuJEqXC9y1FaNQ2hfRqFkQdK9fdL9Me7vgaTlwaMGC26feDdFjvmGgMXsk330IBSNT
         OBNBVGfx2/dnw8NkHOA/6Sw9ak/aBCWTX7vhW6I5vLeam/QTiWBCSVgZKmPjmhzyCNBp
         mA9g==
X-Forwarded-Encrypted: i=1; AL+hErFBiTMfueAAyA4I/m8rETIlZqAU8AqtabB6Y9YcxSDJA2qJrYlDQoIMO6xXh0KTtnj/aru78jLu4ySk@vger.kernel.org
X-Gm-Message-State: AB4q+uF2bwq1jTKNfrZvVldqau1H8ANHw6g+0Cm2sJBVKIl0gJBJ5TfA
	7bsPlwXUpAFZ98b69oBSFJD1+fwuKAqVxeWrRImNRYhu11WCydWPZjPdpoGtMJMHGCS6rY3g8Eo
	diQOXZHxrU+dexoMXmeFGFXl3wlYUjsG0p5Ik4SvR/XwmhGPLRp8qfNhURvSa3ZkM
X-Gm-Gg: AZFdTZcp3lkuQd6pBPLrtx5xwn38h3I02drtd788zI2BP6931r3MsZb/uE5XNWI2MEG
	QocIYBqHTStBszWgPVikr4U7vw0owCwtC24BtxjF/q6FswwbdIqD9OQWViy3+m7VsDqUK5BCgJN
	I4LPblQPms9jdRR9fmT6hjxnGB/z5M9VPAeI0nZefF5+Y1RcQX4LonQ20rNDUdRp8fe77tMViiJ
	XBJtc1qBQ3I1lc6Pp9b2dX6FyGg/vO8eTNqtLuGnOTUBCk5B6eYJm8ShOMOdOIi/QHYSvOXprYe
	NFPqABsYkN6eOFwoGz07K0dpxqofEpzRFDy4xABvXtOlwzVk7usWYuUlm3NA7gAL4nhehxdymOH
	TLrpjIYwL2aRHxT9Ay50rDsRy2uQjNabakR/OmgP43jw9zJ2xZDwKnOpIWOEpZVo8kUfu+ZolD8
	Dq
X-Received: by 2002:a05:6102:6a90:b0:7b4:bdf5:9307 with SMTP id ada2fe7eead31-7dd6c36663emr477215137.30.1797514926654;
        Thu, 17 Dec 2026 05:42:06 -0800 (PST)
X-Received: by 2002:a05:6102:6a90:b0:7b4:bdf5:9307 with SMTP id ada2fe7eead31-7dd6c36663emr477202137.30.1797514926062;
        Thu, 17 Dec 2026 05:42:06 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm12179025f8f.43.2026.12.17.05.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:42:05 -0800 (PST)
Date: Thu, 17 Dec 2026 15:42:03 +0200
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
Subject: Re: [PATCH 02/12] clk: qcom: dprxcc: Add support for Seca DPRX
Message-ID: <yij44bw2rmgwgx6zwl4kynlxpuutjvjaomcwtx3ufyb4ihtuyb@jp5jnrvx7gop>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 8dlbAYQFi-qXEzq-ZvCKKl4TcNUFmp-8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7EI4+j8S2W8e
 C5RhaMUCl1TGm88jOohkCpnNDMrCCjVpZ639r7NbzYz2Rv0X69yqrbI1Cva0oNrBrCi5DqgdZIt
 PFwjgExHVlQlLqvC8p05tpYO3+MVZLQ=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23e6af cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=WQaxdvr6B3WHgvLNe8kA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX5cFPQg3tXbH6
 kV8jHsUXTgTdellSmwddod6S6mEcsaxDj+Mr6kfOQHGNBrmPflXPRGP+s0otp7g+GnwrWaClHWT
 Ky5GXtrWfulKUZTRm9qM0XW/Qgt/AHwrjSJmUAAb3xBC+nB3jPTZdEqVQpbO7FjF8IUOyvlct0P
 mEtJM+TkvFtvO07aGCcrq068drX4SeIrre0d8MkfXD9C1aZNbBwLtDVBLNnl0nk/qtBtcPSLSn6
 s6x/8S+TimXy2ansysKAB+uVp1x2wABKtI4Wvk0BQCgnDJTG+PyXMhm0MFVv+FpTHB4pDqh3T9+
 7t2AdGwBd0vJMhP94eVC8LsoJWPXQvhSJm5gbQT5YGJH8j1zg/9cUGxat+UjldqtSovfY7cRQLz
 BAD+5LCB5Iy+eHjnQUWL58/gKYOSXc/ksS3xYkVNgi2JOG7wTkv4Sk2yctF/mbs9cHjReR3yPQ2
 cbzsFU6klbKFR2Vi1Fg==
X-Proofpoint-GUID: 8dlbAYQFi-qXEzq-ZvCKKl4TcNUFmp-8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054

On 26-12-17 09:26:04, Taniya Das wrote:
> The Display Port Receiver (DPRX) clock controller on the Qualcomm Seca
> SoC is the same IP block as the Qualcomm Nord DPRX, sharing the same
> register layout, clocks, resets and power domain.
> 
> Rather than add a standalone driver that duplicates all of the identical
> clock structures, extend the Nord DPRX driver to also drive the
> "qcom,seca-dprxcc0" compatible by adding it to the match table.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
