Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254576;
	b=y8nhue1bVkfeufm4paaHdhPdlxIOW9gncRmjMLkBnqVxPJyERv2gFjjWsB2e2OX0N8x+
	 sLqschQNxo9zkqO1CUSjszGPrYCMj/MBEVrgTkQem8I5R7Pr659L4MXgSFt3zGmTlM0Ql
	 3e5FikoBytme2XCwsBClFqPyVUgauZBF1zlCsc7r6nyIwN/LMVq9gwgWmsDnTh6+SUASm
	 5zGyWGfI/4JeAONpme+hix4+XslpexwM6d2MWq6BhIld741+xFX8MuJCWFMLuu/9zwG1I
	 l7/WlXq/ygTpbmmJQmCIF0W2gF8ULZVXKr6OlPJYJ2w4TKfCsd0xulI4RplH9v/nFGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
	b=T+7KiI8VUM2X2TKoB9nkepyay2a2pftSL3aT+0X8tnQ4IbxolPEPMWkKPbt0a3yuRXZv
	 Xmx54rNcpQo445T+JxNt8Z8Lx7nBNOBGP8gTPrrOe2/rOs20URiTb7K3NbHYVPf6uurU0
	 QErPevIuT5ENROe82niOjsmyGJIfpOA0Hfnp0+dj61Qmo49GJgh4tQSqTaU8DaXr+Rg0J
	 R8HQEx7d84rpogdsq1bleKpe4QogNcOoxYgSTbJ/CA5v9kX7IAflDUzJNQePD11Vl1cDv
	 3JeMRwS3aov9CqZRyQGnTsrqPvxc3z3SAqqbIrEPKazQ7DH0obeZHTHpJ3SJtMUZyjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EYQr/OCE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gFi1Kxfs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8490A606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8490A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EYQr/OCE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gFi1Kxfs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHFBR1586991
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:22:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tQ5P4CNaAeMu5n8YFfotkjAh
	kfZN3Wv2Ypd2ahbWY1U=; b=EYQr/OCEGLEhIEj5vhJwAaN2d2BBeys+hCZIlSIZ
	nRa2o1UCIHli0JMtNzamV6wWjjISnFk8xTJDTps+4sLzA0cKurSvmmMhrGuXS0co
	aNsG52HX0PhGxsxEpIFztunel9ptgb1WfgFbN8y+9Vc40VHxL9eGNrrNtS5K033L
	3gWVx9g84jLsnpWXG9Qfl5DIvnXyNFx60kXAZ1GtQM7suwHT6/mBkaTv5AM88KFT
	tK4Ol4KOR52Rp569eR8txkkxgn96d+tnXS/ZRS6g96d3cR1OrH5hMHnTm9QVjZaE
	9XC0XODlM+4K90KOurC3i65rV+92rO1QrHDl38CUgcjNCA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988pw0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:22:54 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921db6a9009so58294596d6.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254574; x=1797859374; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
        b=gFi1KxfsWNPYmDqEetJZDm27gmoE7cU3G5uOvpOnTAL5NzQcV61qupsXMTdmBINs3J
         DsW7Lo0f9fJvsEWHmW39RPLvsowcVDRRGsZqdQafAg2O+HM8aqMmLjojS2BavzmAzXHW
         VnbzNouWC6nH0uzL7ywzAFBHb4tfYdsDLTbbSMFqitBVyje5ZbNugVLnZS5fXUR0iQID
         vQf0wXKndJRRZwTAKEbn4sThldbbyA0z4hrnwVPiCjdqDZkSXtoypyv6l9O2ZGn+lFE1
         bktLF0gM2fKre7bkXwnin3bxjLWlKGZsfZoY6e7o/8/cQq75pnpYXQTZX2B4LEFYsBIS
         CcJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254574; x=1797859374;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
        b=gtafOpKcAwiH+MycDTybZxqpJXXP4G6D+0+hXoYuOrJMN/QE0Sjvk7V+INI40tzVF9
         kB2hvSDGYk8GDPi8+Ot9o4UdHHPnvtiIyhcJh+P/v8soMz6E322ayFOrVbBYrUCiOhKR
         AValCQloZ+NTE8ViGH+HyYwlyBQQ+x4Ru1jTeGeIHxsHgvfy7p14DbptelRQUAqp04En
         21MX4OwHNGwkHGEQ6SbP5mkhhButJsEYcARIPw4DdPYO/cTThmmd2zhBYvVqO3V5ZvWg
         ieIOXTrlhIdmkDCT+C1eQX+AMGZIfyQmarX5xkNUyt1bX+68ha07rDXSRFhM/Y4oPQMT
         HYtA==
X-Forwarded-Encrypted: i=1; AL+hErFQ6AK5q9n3MOPR2sNNN2tJqc4uE6TXT/qEL7B2/T5NC4US01nzIWJVjp48YsxseNyv0VleCNT/uZmE@vger.kernel.org
X-Gm-Message-State: APuU4Z8WEvNS2YtBLscg6tsdYCmum3kJx8HTy0+i2bKav2iblX03W7Q4
	flN8FM9/UCuS+pzQr4Loz4/VW4qCGhFucbqqHCYANl92nqs3jT47XCkowdmngVOzJtXPfIw0OD1
	0KLCr6ZeWT31DP+HRDlMp9sbnrgYmxgQ9Ph4Blb4ZSQcNMPDOklkvF9XH20P7HFPh
X-Gm-Gg: AZFdTZeAfPIykI7uK0n0ItHg2EVj3hmCRAmnfhXfHznZS47tOJ9nMaeQ+qONe+jHDv6
	8GEkPfygZS8598DYT4/sQusEI/FPGf3hgfB6qp0tcZeVoSxQ3CX1hnS4kxopCZRx/gdh2U3tdOY
	tJcblvp3O5Xx/o3d3T/yJ6TA4nR0to/vzmqv0d67Gr2OPV4dBs89KpKB1Bu2Hph3xysF0K0AULx
	nrSvowyVcomKV5JqRy43Yi8913XXIXgoKze5ogTSRpBVtHEdvIfbwLtTyooFMen8dZ1ewAHh+c7
	jjdGJHYuDJM7oxUOtRxwdl7GA2V/DXtklwL6DsOHFRv/v5r1W4Vyp370vrC5L4mM2pkacG6mNzb
	435NUAShv7w8h7+Wdl2lZlIgdq8L6xfThCkmgmlMqB3BRjiB404f6YW7ncJmMlGy5nTAu/OOBJw
	==
X-Received: by 2002:ac8:480f:0:b0:55f:9e23:d45c with SMTP id d75a77b69052e-5602a6ea160mr8208841cf.17.1797254573542;
        Mon, 14 Dec 2026 05:22:53 -0800 (PST)
X-Received: by 2002:ac8:480f:0:b0:55f:9e23:d45c with SMTP id d75a77b69052e-5602a6ea160mr8208511cf.17.1797254572917;
        Mon, 14 Dec 2026 05:22:52 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm278616525e9.1.2026.12.14.05.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:22:52 -0800 (PST)
Date: Mon, 14 Dec 2026 15:22:50 +0200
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
Subject: Re: [PATCH 4/5] clk: qcom: rpmh: Add support for RPMH clocks on
 Camano
Message-ID: <eewvgrizg2duy5fhjmbmblrqngcsmchp3ia64vvmjnrx4b7dtq@ozoyh7viaurf>
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
 <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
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
In-Reply-To: <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fedae cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: DovKmiRE8XtuiIC6tlmoa5IAj9Mmfsgm
X-Proofpoint-ORIG-GUID: DovKmiRE8XtuiIC6tlmoa5IAj9Mmfsgm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX4M3whB0/M1cm
 xpgGztCj79D8ScDPCLxCnZXwHM5+vQ0ilcXwXb75zKHfWNe1UOfpbJ7y9kwCWVICZ717fue+6ID
 wc++1Ru6scQaPb2jrxNslglMciPJb6D162T20aMLUwqPwisUENwnnDKJ0tJ7ENj6TT+m6rVnH/E
 GC++SarqB6BOFWtJOC5wCxNTs98/jRxj2h1vkMQtFwdj6yMISg92Op0qxYacQW4UmnU9pBNBnEW
 ZjY2SLZWnoHZr5scIXYynfj0XMRkU/kVfSkEqRzp3679oIiNiEHQqfct+3l+Mr3o2p22pHhk9qK
 P9AqqrlpFIZXi17awRSTtaHk+21a6x1levHdIJEgXfWHbE+xqgfWwvvphh+eKZhc22zhSktYBna
 RH4452Mosl22Hkr8xQWzuIg9jgK5bv0RMSIOKTGVRX711FzuAEvrHLurFsB2AYRkltCwlnt1pbT
 ao9Jy56K20j24c+aQ3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX+vkxi2Ad8jgo
 ZExO3FKSwuZ3WuqRW3WIU+T/ZYLW1ksfZ3rLo764W3Q+23HBbkDF8+FjebXmVPaUEsIRmF29bbL
 CdDOJ+d6+SYguosit27+VGyVMMtZ5VM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

On 26-12-14 07:17:22, Aditya Choudhury wrote:
> Add support for RPMH clocks on Camano SoCs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
