Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360318;
	b=1y2G4McdVzIeRV96J8bUHnWpZsiBWtFiYdWHIS/ixcPje+fu+d2jJgXjQj/cIMTkgnhj
	 Mw+JH6YkH9QJDruaSeWwX34xAnJHgzsAqhji0ivqTlI5iHem1QayVo1jMyM7rZeMGHFHc
	 i5OM6/XIECx6IfqlzQekShyliRVgnLuMnH9WHoJHEtjmLLkVdWqVHAr+4YrvpHBur6Pw0
	 0MyDkrmoh7XVbgSrQc9RYTanMDEGC6GD1CykOwMCzemnQMYCMWniWW4FMQnL7pn6Kq+mb
	 JUm9QCgDIBEwS255cjILJcc1n1FDYec86ZzeYYe+pZThNmJA5g3Jkzy/T/ktKDupdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=;
	b=PNDDJwygG55Qb0KJI/xSwHBl/xc7UoQd82cJmENUHubcwSwk2OV3z450TNsLlVpfmbT5
	 N34S/Ir0nWMdqMe0F5w/Sp+SWEFXbcFgzQhdomhC82CMrrgj6hZKUC8otUll3ejtq5b9J
	 MygmXi0XJ88+/lAYw4LHdkyoeLtz0CFrj88gEkMrJRpuy9oy8Oc7hGiLVGNdrsVpIjLrd
	 eeHxGyC1SiItpfBOds3K6JF4VrMGdM1f9yHjwtec9+R18b2lygvDz9V3xl49Td+shCmCd
	 w341FytE74h7rRbrzqZNRx3Tq/rea9tKsz5AzjAa9p1GX7dFRWXkPk9YbkehzB9ZNNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVXIg0Xt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/0YueSc";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E17B606A331
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E17B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVXIg0Xt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/0YueSc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7v2Bd2537929
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=; b=NVXIg0XtaI8sFV+/
	FdHJsBGIVFWWJZU6O2Grp19EAqx9C6ZaUgaaqQJP8HdcKC3ivBw9WzVyv18c7les
	Bl2518OgE0UlE8wgrSP1D409lVOGLcCeVnFJ1MMVWpg0HMMOIV3zrnmBlORTnoXZ
	EXSOzrbKizfF2akFJRblZeFq+DFRjkV4KqCxcsxjlQaDoV3dq3Nr2XgNILhVoWK6
	NspIKkDa4k21/qwugieCnJk7mQl/04VvgFNCek2BWO0s3/K6O/Vt7veLHbxJ8N1B
	fS2PxMv05IEIKF9QC+OQyy389j+A1cm5tHUh36pEibUzxXtRPLpW3VRdAtzy30Yn
	/rTYpw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfj3es-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953c4593936so932661685a.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 00:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360317; x=1798965117; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=;
        b=V/0YueScMGDyTwr5dGCpSY/EFVkUM0gNySA3gZQICZ6m5smmAsKRlLkrdzfXvCykhT
         F3Dh1ryq1YH16I260iYZzKkY+S3TERRBcQ6YlIb1vrIrxcB2bT+cbL26sdQF7bK7oljf
         2O/m1wq9JhSWYYpR/QwyBRJ7UQPV0gE4OFmjwTnCrFJKbX7QhsFqUh9IMVOkARjg0SHy
         fkj5oq8bvX511nYDez85hqdGZxT5BG2ZPUJkiupy/STnUFhbfAAkMkAH17aJQpz63kD9
         DvkX8JltQoABkUmwCH+3G0krsg4kur9b5k6cMuK5M/bfiCt7sYbVtt0zUV031+SUdxUn
         Zapw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360317; x=1798965117;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=;
        b=qnEzz2vNP8Xxt00cj1FQ8Bb7HZRcOroQkA93ycUE9tYpeLBWY/96YoFUheLSnVGAjc
         oIlIjCW6Ju968w6JH06wxmm0OzUXpoyvNS5nwqxn2mBCp7h+HhrZoJ3b2TuVuvtCAgEW
         EPVi3jI557hiEmRDnWWjtnfWs9a0/spCjwrWdBpHpGkJvAljxxjsyeJX6ANsJTJ6UOKq
         O62Rww0XwAKgMkwl0lDxlbQ0SvNrWW1sMjpI9MhK8yhYZb7I8fnRSwr0xmxVp+4a8FQj
         gO4zmIHCfTqV2ypXIJd4OM5jDKenGFnhdHK+2QWsUDACHHujHRmyUNpGGcAU6k+Xeyc4
         wh5Q==
X-Forwarded-Encrypted: i=1; AL+hErFjEzyE75QoRCv61gFxvJJXxJ1E2mhMu8QWjWwQZ/FcC7NLa8Z5eXOxkHLE+b8Rq7+S43BOr94tli8q@vger.kernel.org
X-Gm-Message-State: AB4q+uEiEOBN9VcDvPGjYkqHoCEMwch/s/IPfr9GDmUXOdFzCP6VzAc8
	yfM5jd3hUY1PJaiOtc0J//g1IDD9/r/wI171AopIzsgGZdwV3l0yaNsvY202v/L8NQ1SFINxyHB
	bapB/6quLiL1WVS/KQhZOCThWeqI4x5uICdPuBL0a2Xi6GQkkvtHQVq20hd2/DJf/
X-Gm-Gg: AZFdTZfDMlSBdgRcwF6vE1GnF2EPYI1ZDK0A8fGHnqlp+dKjQdIwPEYundLQpuVDjAq
	psLoDi0eWCJn+Fk3CmyT76v/4g7JW9Tk8T3yaz2I2Pzs0+Mi0GM2Cz+5HEzCSFO49sMl4IPwPpu
	OSNytAax194uHNmjx9gJRsY2nTvP4kFSdILdAUQhRQCLpWoiTOMvmfyJ0wKVr/GyT6gyZWvY2+7
	r3DjRG4KSDfdnUmT5eo66aNPSTkrevKbNDRJtuLX9iXrz2YWexCukrV7c/DlkEjP6eLGqwn/dNm
	bb7f1EIO97NbCJUtLMBYCvNAzmJEVG6xKm9SP65ueCpD7+rZlUYuec0RxdS2e2W/NSAD/LsOi8R
	YlN7eyhn7HeT3NoiyXpgTD34slekm7airv/uQ3YibgOZ+4Wl3+ZwddAicmw6kOT7I83ZxK7L97s
	sE05/m4xwS7NLc5s4HsicJXH6pbbpcl1oQKD68nZRPO8R2JY0KksCOCaZOKQjrP8+yVg0HrEYO
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2923990585a.58.1798360316590;
        Sun, 27 Dec 2026 00:31:56 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2923988385a.58.1798360316129;
        Sun, 27 Dec 2026 00:31:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:23 +0200
Subject: [PATCH v3 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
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
Message-Id: <20261227-sdm845-slpi-v3-5-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1499;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=J9PdNyj+3tJ8UMopPcbGersr9b0fhplgy6ll9Zq/U/0=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bBmQe6n3R3WbMeUHAsXSHWkyKUM9dvqXNQBefbinfrl
 gf8W83VyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJdDOy/895H9TPzzih+K/d
 FqfvARNOp/79MSs4VdTYQjpQlZvlwCWzN24KpyP7K1UjVOpTzzDPmybiXZm4rynuk0xP7/n65Kp
 bd2Tnv7z9obX+e01MULaL3t+APqVp58KKDK+WKltVNRo/WPnNOPiYXafdw8b17zco8rw5L3ytZq
 piW+Q9b/WJ7B8D1iV3sCSfNX7p5JG8PU0gXb2Y2V/j9IWEHmFW87DU1adVZP3+yL88usXnS+eqr
 5cPq/zxW2YRul/F9UanjlG7Yv0kLakb15VuvghSWeoxXbL0WEPyqn++MopXo38taHWKY3tdvvLD
 9Y7zncfZ89UfXTpmoPyq5Ogc3kvi+nVp0yM/+s94xswAAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfXzl9Set7TpFG6
 zUuo/kY1Wo4IeNgtVTSffjX1bIPjN0H5PnNnlctYF5MFpnvRt5o5O+LPK9QPyYxp84HN29JT6Tn
 pvY6EITHWzuddVKyNqI0EH4Jtg7tibx9Q6q+exl0MBRD0QYfO2mLNA2oPGouTMgmn2Ab65fuWH5
 tt40rJhQhcOmaG9pE4d8kvlfUcRhO21zRbJbloOAfK7Lf494mifI1MUuyTE8ZdEx3qOsLW0ebYD
 8m+Ph/W7ic8246dhq3VuJttokuogwUMtGN2/pCZ4tLHREd6CwHrn48ObrNH6WV88JjCQnaIIyLJ
 rmJbuOEpQm1OCb2gnqmVO+ZHUxhnsv7msTrMDfRtE1UCB6Fw3OyLMfOvPC02wqtsg7qdmTbVc3W
 oTf0jAuriU77UDJ5l+DMImB6SNSDROdZdbYX/H3CetxAH+pbYcAo1sn4KojeNumgEug5LeNcaSh
 xJ7fNpBDotEB5y//vtQ==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b30ccfd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=6Vas1cs1LZNST9M3KfcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: wWsalhL-cRjeRmjklO3SUc9pfeoaU_IH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfXz+m/DjMR8uCg
 Z1PiysKVDqcC15UJUntkfEXFcJNVW+YyCH3Ag12lLfMAom4Em6oS/a10SYK1+veNDat48lhIwKR
 sEFiYTkzRDGNXYISAL8ykxFjfkbDpVc=
X-Proofpoint-ORIG-GUID: wWsalhL-cRjeRmjklO3SUc9pfeoaU_IH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

Enable the SLPI on Primus. It needs a memory carveout. The firmware is
relocatable and the Windows packages only ask for a 20 MiB region with
1 MiB alignment, so place it in the free space after the GPU region.

The firmware is linked at 0x97300000, but that is inside the ADSP
region. A dynamically allocated region doesn't work either: TZ refuses
to relocate the image to 0x9c000000 or 0xfe600000, so the carveout has
to stay at a fixed address it accepts.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
index 2311c5fb44e4..d6c09e351d4a 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
+++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
@@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
 			no-map;
 		};
 
+		slpi_mem: slpi-region@98c00000 {
+			reg = <0x0 0x98c00000 0x0 0x1400000>;
+			no-map;
+		};
+
 		reserved-region@9a500000 {
 			reg = <0x0 0x9a500000 0x0 0x600000>;
 			no-map;
@@ -644,6 +649,13 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&remoteproc_slpi {
+	memory-region = <&slpi_mem>;
+	firmware-name = "qcom/sc8180x/qcslpi8180.mbn";
+
+	status = "okay";
+};
+
 &uart12 {
 	compatible = "qcom,geni-debug-uart";
 	status = "okay";

-- 
2.47.3

