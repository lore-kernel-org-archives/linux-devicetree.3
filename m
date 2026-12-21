Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830138;
	b=0yjStdnjMd4opG4nvyPQR5RXzK9rLDDhqVwHQpDW8JJDOBAuGJtZ96Bvy97lcM+E1WEN
	 AbNPJFYV05ucT1wCSC9LXPom5NHk20aeiQYTRSSSFwxOrLotP50zk15i9/ZE+3gknG7AJ
	 IJofCKuYRwQ3dX2OKNE/unrsdmu/8PPYC+f7WaLW8p55UWgQCm1afGdB7PTkdGMZ82K5q
	 EAdXpdlCZlvpiViyPyNTkCTK0WXe5z2dqWShsAIFXLV8zBo3HQOxaxA8CnblOubXDD14R
	 DhDSUh3E7GLZDCLaZ1mEe6U5iQonbrA0bta6edWy9rk4w9GLXmvKPeM8OGQH7cMRZLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
	b=PYlq1zzh4BQJoQIdsgIUW4lEOt+vyEPVduPF66DKss8rfd32z8AFVcZZDZnNqx2vmd5Q
	 Xhj/q/P+Abj6qoWf0cVV2pzJFnkjhK3DTSWmx1N6Bw9PfWC3OJmtxXNOsvmzHJXXLj8AU
	 1CJ1j86HS0sb5jX62y1/Tm85zLTYtk6f8z0GvYHgMb5qQQ8Cl+gbuv6Q8TAUbdcX34lR8
	 hhBBKIgBs5JjgrQgDg1z2MzDNoSltjMh3NpeqWm1dUz2heT0+of4MYPY9AqsTcDgdXdTA
	 BvhqHT6F4ZdckrFEa4l1OZuWD0xqxFbxWw+Ay5+TX2LZ958M1e4FPibZfe5eeFA5PXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAF2606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAF2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agCA2525054
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=; b=ikUFmVXpKQND5Qq1
	N5j3E4Z8hp01PUMYvE0DsxSffF1zWBYTcUj5uKsMIDtTd2Ld9xFBE7mrkz7eIRhQ
	yHv6FtMYquVhuYN6MRiqQU+jjzG77IOGZuKWTV4gv4eapCx2xl5Cer2UvoCZwMAT
	RPxnRnwAHWuDMe3i+e2qXM1mfpBkqX9zZRnaEyyNp9ZcRcXKvDGcVBWgSB4V3uBj
	FQis4ZkTFpmj4fpe9S33RxZ80XBMFo8OpjDcXAzE7hcHmu3SILD3nUhtBm4g29Dc
	VaatOvcdZiXWLR5MkinxeaId7tY7KTpv8h7O4TgA4rPkE3PqaZcgsUlaNoGK3aaj
	BVV0Wg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hvtbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:15:36 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso3435306a91.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 21:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797830136; x=1798434936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=iEpwDETClt9QVSssKyPLSjVkbGClIIPjBMTp4BhqTDoGbCaeHSlHyUHkzzgZel5MV1
         ek7C5YidVU3gGAWIMvB2tAf8w2BWCh2OEVMY/X/2RT3EEnaYqZZQfhIl4O8Q97DhfqTs
         rXu2+VZqWBReNmw9/odlFEpFxSudN8TC2OrfKQLHOgSDnHuNDK3XedJmzoLkN4NFm/eX
         tVDZpydm6OyGGEFZ0LS71NN6InhMtQLopNUiPNMmuRyFVCQXfIDzJJ7jvvDEGT/3Qz66
         CKQYHQHoLHENq+WH6ZBi3CYF6u1wi5X+DSFMDlSxqHPjatSyN9xisRfYNswK+AE0TWdN
         lJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830136; x=1798434936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=tYf6iQjt2ogO1WtYdeEmkYdvzVMwPpGQ21T7fDaFBHPXFXLBZ5NRTCQ6nwLxLUPFV6
         t6q+7rBKjH7IuJbwNEacgAAvEuFabEQGv+l3IiAIgqcxsBZ8RKyDsLldPMm9nyn/T0x0
         D6N6yEXYk/YiCwI4WaYLRtdKN5SCqp6jt3QPSRaC1kACEZYbsimVv6Jl3AwP4e8qASBX
         1TF3fYlscxzOVsimhl8VmFx+jbW5KfpdoZeIAK0bobUBg38k01Xc8bMTtFoBWChPXmcY
         miNFceLmzoJdeAo0VvfRnLuWNhG+mTdhYmR3G+D+sI3rZAnkflrg2fHBfpqrnQuV8tUV
         CSrA==
X-Forwarded-Encrypted: i=1; AL+hErGyJZe3k0beOEwekAhvmuEfLRugqOJBQbl6bfalOek+eJiZOAnjrMtzXG2uxflg2lAl9RHxrQv8dYRm@vger.kernel.org
X-Gm-Message-State: AB4q+uHhYKAVRq0f+s/6sUrL38DqnzF7DqC04lJ9DVZ7hEgZN5xjhnoN
	F49U7ScIAuEQLL8DHGIZP3BNNtPrlhdh3csUZwEAyB6OT5TrZSSWrQHiZGeqHejusR4OgUcfb74
	N3TFa1iAaCAA2KgtvMzXNBlIGSUjWqXpEX4rJy7NVbZtgPJAbIXejp89icl2BVhJm
X-Gm-Gg: AZFdTZfsBBKrIx3PTlgEgRZyDJI1EQexCi4pJdQaoPwmgA9H1n1roPBR6a2l76k+NFp
	FFUtf7PiRv9SGDLuYal1ZagtpwbA1iilYC40wR9iwhhH2DeguOxWpOtq9scJrqzdrK0/eL4jbEO
	o4cuAE6k6FWw0o8/iiA5cBPcst7eQH7aTCupKLqGgmfQCmI2qe9bllm2rtUxdAd6RNAI9eI9pIA
	VwEQN2420nduhfKjzrizLj5nXUyefj4GXf/N0tPWab/DJbLKcKiu6c5FlMkVm0xCG/6K2MmUGig
	lvelD1A9yJKMkOWg99xQAPsC8EQfNbQ/q5+eNhagM+FAaWCiWow/ok6McRYEeAnQkBa4RH8gGBO
	+5vbJaEz+jfsrY/fJQ1nEgS5vTEz1Q3ySDCBUxXSYU98twSh4q5TAmaHBtkqH1kHtj+mtrkP2vm
	cIoZixqoNM2g2RYQyNXnxu/4lNcXJtHd17WQwS4spgOXQANVuB
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160535a91.17.1797830135311;
        Sun, 20 Dec 2026 21:15:35 -0800 (PST)
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160510a91.17.1797830134768;
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Received: from [10.133.33.172] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm9210294a91.1.2026.12.20.21.15.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Message-ID: <443adcfd-28a7-44d7-b7a3-0bc57ec7cf3a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:15:28 +0800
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: ipq5210: Add NSS clock
 controller node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
 <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
 <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: T3ve36izPTQ0WgxgzHy9PJvMvfVoum7v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX60fQJnZBSsrN
 qDIs1TfyJbKhLdn+Mo5mneMAYdWZxSNevEkpRKzsDaKDSGJqG24MX8VeZTThzofYdJoNxcjd5Ni
 yKc+GK20XUBxwI6JVQF9hmyFrfzOukA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX/cLATospY8v+
 JIEWasMekAPU1U/HDrOd6w2s1aI0AJHFerIB2GHLg90o1fPrc3NLBtqaHiQkBJVjZdhPYyAeysy
 TDHBY7qkFeF4rjX4A9apZhKwULi7s0Sra8YIg5qP+v7A9/ulGi7DdDGYpQaJVtFl5okNLsiFEe0
 FBiDdHW5iwzUqz0O21JExLLhog51HNPTej64wDLofs4hkYd4jFBx+iDPsAqi4ZUZd/Ky7cHqUZo
 XgDJhHU//s8tAy3OC5NAS330FyQISB4XkAcJfQJB2eA8fEUS3k2hDEH0fNa5qJmUmCO+Ivse8t9
 qlDPwHMs+X9DO0swfGmJNllUB6/gvPGXW4k9UTp+yBk2Kz/EdwHZqUyFyMoeAw3toHGqtRN7wQi
 gBpi/t+91/wbJp62bSGKkHLyKxMz8cJ+HDTOoKgbc9CX73q9n1hV4aIadIlSe1R9WvQ6cdOkGpU
 jybvXn3mSPtyiKfv1UA==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28b5f8 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=le7G2npM_9UIWpD_OBcA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: T3ve36izPTQ0WgxgzHy9PJvMvfVoum7v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210014



On 12/18/2026 9:25 PM, Konrad Dybcio wrote:
> On 11/16/26 11:19 AM, Luo Jie wrote:
>> NSS clock controller provides the clocks and resets to the networking
>> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
>> the integrated EPHY.
>>
>> Note that the CMN PLL output clock names are reversed with respect to the
>> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
>> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
>> Documentation is added in the DTS file to call this out and avoid
>> confusion.
> 
> But is that a SoC-level confusion, i.e. are the internal connections
> mislabeled, or is that just a mistake in the Linux driver?
> 
> Konrad

It is at the SoC level, not a driver mistake. The CMN PLL clock IDs
(IPQ5210_NSS_CLK, IPQ5210_PPE_CLK) follow the names of the CMN PLL's
output divider registers in the hardware documentation. On IPQ5210,
the SoC integration routes these two outputs crossed: the CMN PLL "PPE"
output feeds the NSS clock input of the NSS hardware block, and the
CMN PLL "NSS" output feeds its PPE clock input.

This cross-connection only exists on IPQ5210. It is corrected on later
SoCs such as IPQ9650.
