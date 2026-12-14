Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254769;
	b=q51Uxsd5ZkeK7vBUVNZiOHtrAtnZNmt94vUZSIajaqjxhRtNKyKjpe+Ytbn1+CzsHUDf
	 T9UyW5zBSJ2QpgG0g2Ou1NyuH+OJSW3AA4TpI2ZBfSVDecKJXyaGDXvBBWsutz2qMLXEx
	 npdB/qGEazaDfw6hw1kupj/dFHjtl+2CkTP3V5u8T9s6NeoTGf35HNk5Ib7+KyIH7lbkx
	 DWhXQj5tSfqvs9qn/lu9s9CQAq303ntPuYOhd19bGwj4nvfyClAaCU2zDKOXtOQlnkWIq
	 dpKuh2OSlXv/+L49bV2yoc/eBoa+ckwv/drLx62LfusfO9IuMZsBEdDBEeJ8sod7Pxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
	b=UON4GtFsp17IH1K8m5cqujvKM+Fx1GMkl8Fdi/N41D96t961qDXztc0rHbTz46uyHMjg
	 8vNqLAMRhvtuySb3KsRtLYjPd1dPFqAEFowY+GSfk6hDLzQo5y61b2cvG6XEWY9uCZ/zr
	 pAW1MWkXST5HgMHH/GNOt4lnanXwqC6NOdErjaIQWoOte/VrcOQPKl3mbyhB+1ejssGh+
	 kAMijv4xF2aayvbkQ4/gwsPqusfp7cWLSUV5I5bGiC4Zo8JzX5PMJImqQrtHFyakaNxWc
	 5FD84cltYZP7WMmOsNVO9Ni6k+iYNmIikL8DTFaq47ebEzMQxk7DRMm+TQpjsrkn1OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OpgPFylS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZugX299;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9A5606A334
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OpgPFylS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZugX299
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLAR802716
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=; b=OpgPFylSOHomGHPM
	QSzHIUOcGz0LeS1o3IeSeW7e7BsVfZ5Muysoq8MoVgaSYKQv6VPaXrBWOPAkJjWO
	w0hAK9iwYk72ks7WrbI95rc4p+s8+HLJc0gqBkECn2FfwFyxMHUPKPPbw8SA5lA/
	MKGMXqH7FHXQ5Z5GXAVKtrC1Ly3vOYZtvpEA3B11CRcEufoA46Yp/K/15D5WS24s
	0f/zqF8mJ4xMqoiwODBklDOo+Z6D/EifjAG5qFNtcw8uySsZqOK2JKvCcPRIcrHz
	Mnmr93HuI6sMQOWJLb1j2bSNq5nImCdGwth3kkOl/JVPSayBNQrXJ0BHZtByPzbK
	V2oOyA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxph1pa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:26:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f5dd405cbso2249881cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254768; x=1797859568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
        b=bZugX299fn/bR9HKbAHRo/6jVH3tFFVre+sF0LrZ2zPQ0IKFYgmbW26QqrVVQa5aW2
         NDqPaYlReMhAfkXqZc98pgucbnoaY/3S0CxeUe5HUX+IHMcZ3wRYIiggnv+GdxK0r4OT
         y5fBcgsmQB+UU0RKwuYmtjS5oy8HzQ6E3i0xtZgrsaiwsAimmvl+0cptj3aouijJYcAo
         /x4EQX1PTtAK4Fw27vHnUZRfH5H/wT2iTFEhsxG6MBepw1XCmBqhvNNHlIC+3X9wwYMu
         AOqf4i1Rf8ie05YG3kYtX0B9mx03PoHAa6NIimjTLhzw3F5mK/Iv5SflubqWzsL1i59B
         Opxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254768; x=1797859568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
        b=WVsK7xeTAcQSmbX+LlprQanhRLwAl6So5Z3p3yunYAWcdfbN4wLr3dhpX7mAial5bT
         Zym3/Lqhwj5lI9bOv8ihBtLXJdQz82qIR/oOu5XpH8SW1/9W4ZoG2qmheRDQdOy22JuN
         F6nKO5E90Jd5AuYk4aXArw8TXRJ3DGY+i7Z0ELjIqiW7rRUEOn8dCnuTEdQCK8kTlr1g
         qFHaBb/iHWoynZlon33PmG6YxdReqagk5MF6MnF1S9rrsg1SCCo/XiB4Wx6p2UVquOSI
         60EossE5Jlxl7UeASHBBaCVMBMfs43U8aYvd/7tF3Sm+Olod+KiF2k3+YFxTFshA/s0E
         A5rA==
X-Forwarded-Encrypted: i=1; AL+hErH/e8R/3D+5QRfh8xn8V5AypLgkVKArnGO/9R8F8L6mXFhdpeRFrB5N7A0P9LwSKVtnrNbTV9R+ILgS@vger.kernel.org
X-Gm-Message-State: APuU4Z8pLiMRVG1WqNyxI11Sv2/Ryn9a50dSvkqwl1H/0x93TY9mOy02
	pu4gzaJUZY26U9hBNsip3CAL633TgpCfSgoCcM2eoOwtE6Fc7T5pE8MdQR2Gc+dMaIVlwKlunnA
	SUZKcuqrtJur5lT5CHBlj/JI0EL5jkCv/KVNqpcaWAP7LvrCVor6HxlE2ixGUVGfK
X-Gm-Gg: AZFdTZer8o7X39PO2H5ZRlZkYx9nYikQaAmZ2xhr4NyZkhBZNUrUgrCNCl6AyFXzWHZ
	eb4rYJpQn5Ll9onqC138tJ7HRcWTv8Yvf2wzzHJTQ/HLNlCZsM9hfgCEP7/F5oZLXAIlxg8uscf
	APtGgQDQwht5T9zMZ5pRkxf9D5bxZfHuKPsUh04GZr0zvVCNR8zt2gxGCpTNvCU+WV6HSELU69t
	cSdZlyqqgBM641GmsY0LgrDuv5cm7eNh4T5cZzjxnLFBb/pczYtbZieiKXXmuvtDA3IEisgbPFm
	UmjqzyOBICHSSuNNh5EnlYA5kF/wP1JN3XDxaCp1iyyPnKuNsr1TsLzZ9OkOBLnNxHEPqgO2cra
	s4uAK+rLTLoawlcP5iBLfAvtUe2kRmfqasHHMpiNwZ+DC05asrxxFosZY4SmqkLWxe2gzOA0=
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr167589621cf.1.1797254767673;
        Mon, 14 Dec 2026 05:26:07 -0800 (PST)
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr167589121cf.1.1797254767238;
        Mon, 14 Dec 2026 05:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601789316sm177465166b.24.2026.12.14.05.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:26:06 -0800 (PST)
Message-ID: <fb923a67-5df2-461a-8da0-ca56887fff90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:26:04 +0100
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
Subject: Re: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
To: Hikmah Gumelar <hikmahgumelar@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Tuan Kiet Huynh <huynhtuankiet33@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
 <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX0SSsPv6IshXA
 HfzKsjQC+0m8j1kc9LdM+0HTI7CqdIk4hRuZ/MgQXnMd9u1HoDY76ZC3Z/HWHklYCYG4mTXkOKK
 s5/5XWot+0N2HnSmCZ8Wx56OBAVyRgPFmyhKJTpmP7qhAxftjVGUNt0OJuk2iiZ0HKLlZpaxXAR
 pmIGYLlYts3m5rnyn8QzW76DByR9rp5/LlYkM7Q2ep2LwOzPuV7/hQVuOB28mOREAQ9aZStDTGa
 jgUJTPEm+lbRbUL70p2XjoH2Hj9ZRo6BLpa8x21i7mCy6eetg6e+lygKbhQNM8w9FnMgqbSjzSJ
 vxTSw0bgliyZ3/PemTM4fQ0569y0VxG2yJU3kCBuAAbuMtzkzv53/fjBr1PDncTEEdq9944Xbkh
 z8L3deQiIJtdKat++swsp0wtiCuY9PCEtIGDFjmQlvcySlwmhWb/LoOOJ33Wj9sz9nZABvsRSeJ
 gfnwNHgRWduvKvvAMeQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fee70 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KXGLyoiwQHmIBpZKRX0A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: x7qQy7W3l0q1ISPxxzOwIiA9fW6nv-yz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX6rrl1yAf+RgJ
 8Bb9SPEXb/+npa44v6a3rebBuxKsCPzFztI6s2x4obi2qIwAh0tMLXSyWgWpqGLCOT3W0w18VVL
 PHUTOQle35rx0efTxVs1LaFkdefyZpY=
X-Proofpoint-GUID: x7qQy7W3l0q1ISPxxzOwIiA9fW6nv-yz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140053

On 12/4/26 2:49 PM, Hikmah Gumelar wrote:
> The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
> with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
> MSM8953 platforms.
> 
> Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
> 100 MHz), matching the downstream MSM8953 GCC clock table and verified
> on MSM8953 hardware with CAMSS CSIPHY enabled.

No, the current table is correct. The div2 clock definition is missing
a CLK_SET_RATE_PARENT 

Konrad
