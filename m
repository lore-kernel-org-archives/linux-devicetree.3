Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279862;
	b=oawaeKtYvhMy0P/r1KVD16S7MrFs10WGU+cN7X4y2D0W0JweyQSN7Srfhyn1AgNYj9CW
	 KuLVp6JJs1HDuOHDuaeFHFQkQkhkpQOO52z1XllEa7+64HamYnEdF2oyGT0T+1cc6aelS
	 dlQmuR5RRW2ZUfVj/Nvb5AV5olr10YVqb/tnRnIAGL55vkicsggVvB2UhCqR2N5DSHR7h
	 cO+p/nbLHdMH4/yLE0sATH7Pl/zaZFTe00EIQTtHLZutIK1V6fzBBVcVaM1gEXBJ/fqtf
	 ft5LNZ4l84nS7gl8PvO1HAk94eMEyD2jYPVEygpe4NpMmUpfLH6c0pR7PKdTQGa/GaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JXAkLHUPXqMvC4dG5QzDij+znVEj+9qtQ5ecH/uDvtg=;
	b=bO/iprQTgeU07M7As1v2xmjXRI5dwubGjv8qF7KAcE6eTV4AYOPiTSPNZqPb3IglYZ4R
	 JSCkk5At9zbRoRlO4+BaFcWvRVMsh8lL0NbYP9ld71hiipavO8E6ngx0q2NdLAfYSWYwg
	 i/yRNkpe8VQuRRaNdxnChjGCKWu3nDG5zu66VId6BYc5baIzI7bMUVqQs3EpGBHUqx2Z4
	 vZjgSPff+8f1kZGeQ8/vhRVnsG1uAUjSVN6zAciP+DfGOfBQ1kbsSU3TOk6KYcHIbffsq
	 RF7Ua7TK4lnS9NoNNySZP1BvHOyh0aVeR4p5io+TsnhIJB1B8j4ZwdBL3IUDoHYlXbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HU5Bhc45;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihT0eGUB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1EB606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HU5Bhc45;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihT0eGUB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3365BA2727215
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 06:37:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JXAkLHUPXqMvC4dG5QzDij+znVEj+9qtQ5ecH/uDvtg=; b=HU5Bhc45tSK57cBd
	nUO28LXQb3Y7qA9k6xubJxIK/GO949ccMZP0nmUTF2BmQDy0DcSM684Y73C7ABFO
	8mTYlImXHD9UxQ/u3RTtimFyr9D0z+fRT9wyBZNOH4pr9qef+oGUrxyus+6mi9bK
	XmIVhKYt6k44veGMxfwNOhvg6NjU+xOAHWFE2VRWHyawS7FFEhJkt9W3A7pyJHo9
	FzttoMJkK5Ee5Z/OIQkIxJA7kNKbej0jZN6lLDSLJu81fnrKC+A5tYClajM5Ew5T
	w55LhmsQ5f+znB5ynvCD+AbAXvZnou26kLZgG5hHeRnx+WeNiVFcstil2GeVlSl4
	l27N8g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyuttk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:37:41 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so13153706eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 22:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796279860; x=1796884660; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXAkLHUPXqMvC4dG5QzDij+znVEj+9qtQ5ecH/uDvtg=;
        b=ihT0eGUB41Y8d9LwQOrQczIjIQgOz4PyCBVOZRV/9bQV77uTQmggvz/SKdw7k9V+Vm
         7z65+RXBKQSHARrHIJy5fz4vVeAXq5RpOJfYHGNetgitvIbnOAwulOopUGi9F11ira2Y
         VNY7s/IrmvBqHVj9UiK8TXIFKlpyaABsrR3xov1MteTJ/AF4bdo3Mc4NndRe0T2oP1qf
         N4h4fDQOrGdTzQ6XYuZq8THHI50fmEE1jY82kgbaPS0kdd0hA8YWRa0Av7V3spfZ2hKy
         G9nsIlvaGemEnKHwSaXk+RdAU7uC05Etkc423lHp7dqvpfy+3PBB/K9ZasLF8itVYoSq
         1ICw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279860; x=1796884660;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JXAkLHUPXqMvC4dG5QzDij+znVEj+9qtQ5ecH/uDvtg=;
        b=ezf4ymtmhDFNYGN3TFARk5mFH7FcRikjdAC9JhwsljUMajMk8UV3TvQpauwhG8x9RR
         KPyJ1NsjBSeNXcKBhZ+/z2J2mxKbTrhT7JtrFVbdtH6jywlNoObVSz2/MR4T+lu9EAf2
         rRvCHGIbddzUYB4/bdBbVebHzHIUtHx/bix+QjN42ujvcG81UBRxlwpNUOu95u4mALJg
         OWzfcCrBfCf3N/oZ9ITAQ+yvoGNh3SvOds/wI+e+DdD6AaS1n2U7YofKY/NknA4ToSds
         ujJa5Fn3JRi58GmJzuovK7IRZvB1j2zZRXVDakGGXQk52hb0AS79Ku/VC/b6TnWidYi3
         QkwA==
X-Forwarded-Encrypted: i=1; AL+hErHC3BSACf5S7SNx930RrXHuWWqO+MJnEP7dDLQvxU1MqlpPpCyKhzDr23RIw3NkWgxm23i8UThF+9ej@vger.kernel.org
X-Gm-Message-State: APuU4Z+PrwsKQusAbIdV1B8kM90oI3zg6Ngw9cxpW9Qb0iIXXbxZ5m7V
	og9zZmfKsciVDBolbPrW11hkZmv6Utx8L692kzExwbgAM3LFGnkfKGExz/gVDlQstMCCSsV6OF7
	2517PqvSutkhNxMWKyDpnP5P8kaWByBX+mhNgxA7G38IKdFJ1RN4ihZ953We0SbqR
X-Gm-Gg: AZFdTZec1A1e/jkyRWU8SFg9NXHxV6R/sePgli+7lB8f9DsGBou11hh9PJUwH4cRcE+
	pdfqtnK3e57P/J36b0ZQ1THSbgZuJndwsm4DO/+UGdSaTlijBct6/38pLnJfQpXnqVYe7QiLJDW
	cjHa8qbTYZ8mlmeywZOdfSh36jVAX72HhYNqheTSg9XaiR9xySobHrYPuQFPfFtmK1aKljb6Y5v
	iIu+AiTRv14ez4qXA70lM1uIkuvkXMUknNj+epObpGvxfGLF5GMwzD/dEMXcRu6Tt31QFub2+bR
	l69z4E9TmdrHBjEFCjASM66EINo4WPsVhvWj2+8mSyZDqFAXQmc31p//XcoirpufMX5iGZYQRRh
	oM6p2vMlZyUaTrvbALZkgcLjNOPJqMakpsZMEpAbFqomSoD8oZWnKbNrD4psT7534LQH30CPMyl
	XSogMjwkqtpZGwPwxYCY5UUqOjY+yhCA8uCDjELkSf7yE7M8S/nAjMKcw0P0HxpYHKDTZaYuzBO
	PVRQvRySJMc
X-Received: by 2002:a05:7301:4d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-3870db0f2b7mr10413939eec.15.1796279860117;
        Wed, 02 Dec 2026 22:37:40 -0800 (PST)
X-Received: by 2002:a05:7301:4d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-3870db0f2b7mr10413921eec.15.1796279859611;
        Wed, 02 Dec 2026 22:37:39 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm85547502eec.0.2026.12.02.22.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:37:39 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:07:20 +0530
Subject: [PATCH 3/4] arm64: dts: qcom: ipq5210: add reset to SDHC
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-ipq_sdhc_reset-v1-3-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
In-Reply-To: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: wsxzXtWdivrArJDI7rK6B4PVTE3xMSPh
X-Proofpoint-ORIG-GUID: wsxzXtWdivrArJDI7rK6B4PVTE3xMSPh
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b110e35 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=v-amYK1IqqXJikkxqtMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX4k7xRqdIwVgh
 MGJIr/k8pXfYuxt4Yfdg6BBZW/QRvmrEokf+PpfVbC3gWU3iHL/0RoyEthC1yu+I7mEMM/gcYd4
 BrnhY8Uk9LZmvts+hoi5UDlZX6M+Fi0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX7/BNaoxajSZ+
 fS0fLc++tp9RL0THzQVs6RI7FdZqapINPK3lK+IGnbZ0rLoBRSAsIQI2Vaggm93soscO7kdLGOn
 oDWXekeeG4UR9G3NmJ6SKejmFhXfeg/dTWjd6XOnTVYhIToHh3FR0XbLSCgsosADCHDgVc+jQn3
 65eE13e5zSG4MtLhwGyfk0d2A23EAGfVoIT9wDalCTb6Oj9fQhZPHNY+TbSdyiNFY8zB8WB6mzN
 S2M9RixQsiZHKJgawZK1Si1XzUWzij5WLWMcBN6sOphY6Gz/+GMrcPqXkwz+ufvjm2tJrIhzlXv
 7rfb7QiD4MV8I5TD61L6Foh11f4L280XORisUPdwRLFpIUqGJ/xqigeHKuWH9/UtBnbcIgHCEgJ
 6K+YZSRX034NBNNxMrbh/we5ZgmyAmvv13lVloW0FxGxn+en2zuSD5c0L3ikPNy8IAl34vTnBN2
 itRMdSlTRhU4l/6YW6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

Add the reset to the SDHCI controller node, so the controller can be
reset to avoid timeout issues caused by the configuration left behind
by the bootloader.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 0c1ede0f73b2..ca0d12c8fd81 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -224,6 +224,7 @@ sdhc: mmc@7804000 {
 			clock-names = "iface",
 				      "core",
 				      "xo";
+			resets = <&gcc GCC_SDCC_BCR>;
 			non-removable;
 
 			status = "disabled";

-- 
2.34.1

