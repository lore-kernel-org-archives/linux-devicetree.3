Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210901;
	b=STpyG28+nj1+iDPyUEMOwyxz/ykhpizbmqw5F23IZ96EKsmJ7nN14JczBm/ND45jJuzJ
	 MSHPXqgiVFutluCGb5taU/0g4FHy3nmxE7Kayczx+uLRWwwp3wSdZBjPx3FOnVwUrpegf
	 og2ek2m4TkYoxAJRrIZS9blW8GPdc/xBFc7ID71vWmPRp0XQqgsvjFTeg9dbSkhXijISy
	 jbJstodtSfHlB4arvf9q0EwemyPGmFkwpuhVjdRqDPWCOIGgbymlvDlVS6/8n7qguZIU+
	 65kdTfByt/euNet3ZZ+QBGHYZ7koDqXL7PJt5t6XH/vOaFrluJ1MDrwDEQxs0VpratQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=;
	b=ip0Ppualbi3p7FIXOyzXgPNCEJnQqqrxBg+0c6T534psI71du2uBnLM4t3GCw05ngYhG
	 4rUl8gJeuxftYZ5EwGucmHw1pSGcmSJqBOaFP/gFnU1101CrUq7l6v/9gVCmp/z5IwUqE
	 Ez1UIKQTsvZhh/rA08oFGtuYjHSJrtsnHjN2InzwIl/MxQcK0ILSBf5A+/Wy5zVKXOQ8D
	 WF9fey8j3UsgSrS9q4R5vCv12EMUH4ChggUaTfcSAF+aWjx0HQBi13jg8VxwoIPvK92aU
	 uy4kOt/fl1tpThduxBTWD0iNMNFCcMBt/VjpZnIYTpY+wjqeDArBC9M9D0TJQ/cljQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HB6dluvU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e2tAODPL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B53960A2606
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B53960A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HB6dluvU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e2tAODPL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5KiE4159978
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:28:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=; b=HB6dluvUFHy3sj6d
	qfvi+YvORm3UfeEVc1V06h0CqcZeSccaSji8u3QCwmpMFr2IJAPq+B5HZf2hjVWw
	XY+El4tB4yTCoWl/SifWvr7TNEYrSxcIse1Ig0/8EWgn3dPVYwxAHFAu4G5Alrce
	Gvhs53Bk2yPYHNxFsuj0TqleOapjxn1jPNwBubqjluKmD1sdCq1JSQX8/BPdwbZa
	derzaH879pquJvVcWVwZKwppNhWVyMtMbUn2JO103t87Ua9q9asdf8xtaPxWu1ZA
	4dfIUTth7hrcW4VYZETRDbYSTL7fqQTUeu8HXupG3hUx381hCbIZ5kuTuCG6i1LP
	PqvKQA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a02ne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:28:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so1876349685a.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210900; x=1796815700; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=;
        b=e2tAODPL4hBJZv4B6ApZ1UMuLGgIA8usiO3jSBr+7ymola+FskhHycPLKl4Vm7+35Y
         9Xfc0WCGWFjETSE9eLy+dzmv2vT1LtjRDaer0FHgnrmGJA3ZxjZhzqxc+Bv7Lyr+vzUg
         rrFHu29mNUL21QvjeM0hUUv8PPLN0tVGmlGgokanr3B2QE+PNIktcrNNT19a+y1h6jUA
         67T3WKWgW4b7+YEiZcCZpu9St1B1MwBxp6QSch4LuELwwMivPAmuzUbDtluNHkecXw1n
         bqZVV6Mm6A7doZ/1Q94WCh4gkuL3ocMsznf50pv++aNI+k1QpqPWgGMBc/B0ccuVCi6a
         n1ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210900; x=1796815700;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=;
        b=mhm9Ic6vzialTc0w9IXpHPeaS4BK/uDaNazfiFvMTwqv/Lz9iNigarGgl3epv6+qNp
         x+XoxvjCZIgE/U52P+jKq/fjs6olWx8C8coGZ4VYyqLi8WIkKj4K4bm46WPJtp0HF0dd
         1Gk8q2f4sQGXU1P2AofBGLW6TBKLqv7JVM2cV5aMBAQJDDTF9eQV2ohAk2oYEzlGQpxC
         fEkmG/JryIKyN9WEOhj9tM+VrAyYPSPBkOhJM7s3+/yB3MJUU8kdZ8yWqyw7AcO5doal
         oCCF3ZDZJEaY6OG4ratDceCP0BVllaS5O+6o0Sm9O6djHbFj+uj0riDNyUzfOrEd5cM/
         TR4A==
X-Forwarded-Encrypted: i=1; AL+hErGuX7LpUAtebygJXpjwTiyR1G4KeelC9N4VhuDopaFGOPUaSZKEVZ6maxbJVQBIv0Ysl7v+prZpd6SH@vger.kernel.org
X-Gm-Message-State: APuU4Z8Cx/PpJpGm7/VurPFmcEnikVoceDCQCjwpZorVeYI5fyyFekbL
	m49UdPWHZfBrwC9L2vZUGA+nADpyAAs8RQK1vyoByI+aKMleChHidQaIJwBNgfT2IS1Y8gh3VL2
	/YHuYPg2n3DDlYGWHB4HSUQrpL9bk2gelATg7NAuqXgtBWCkYDRpujCREZvNU2WqE
X-Gm-Gg: AZFdTZcZ1ZcX65biDLgm7iJMDUpFPqEJj9dNkk+02wEi4mQHfzSEBlMRF5POO9n5mNV
	MtoB8TbAvN6H2dt1y84zQF2MRjgpsjgop0bW+6nRV2kxxBlra+KXacp0BXmnhrcjP03iLMTa3cl
	S8YuzQEWtsOPoHWPr8W5DbY5wsUsprX4JSeprbiugg72O8l+NDFd9wCb/D6+i3D1V/Z3D7CbxOI
	nq7KFEUrzCZuueF0+dzlY00snzESxFjCEKzYhCsstEhL60NZR/jdqAepYDmm5sjo7EI+/4vsIqB
	CgZ0jPLKExpViAZg5SQDnp56idKWK0jFaZHsSmlDtGMOFJRFf9epJk6rhUd7uu39TkzCiRGStoE
	B/2vEGhjAH+E1peIATBlh2/s2/ETCjMp8lCWo9yiHbkx38XTg/leuFgG7IbtwrVYTZdDvG044ak
	8jh484Ygzqls7391rWbCIfQdx+9BfEb8i8V+K8zz3LSO6wuoI0WmuNbH/wsXRgjVM=
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr7338171085a.4.1796210899549;
        Wed, 02 Dec 2026 03:28:19 -0800 (PST)
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr7338166485a.4.1796210899079;
        Wed, 02 Dec 2026 03:28:19 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1110719355e9.8.2026.12.02.03.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:28:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 12:28:08 +0100
Subject: [PATCH v2 6/6] clk: qcom: rpmh: add RPMh clocks for Seca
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
Message-Id: <20261202-seca-clocks-v2-6-31319fd8ccb7@oss.qualcomm.com>
References: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1283;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ktpfVOaZx90cx6/1ZSp0PnGrGIutSV3sNnVkWmfb/ZY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEADFdUj4BGH4W3PDoVg5GpvnZgHEyo6SyySyg
 Mf13wa5TMqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAAxQAKCRAFnS7L/zaE
 w+rGD/9z1SkBSe3UDDqnGL8MkeMFwy5uxWeaCHWvEy1qqPK6aiYlI9ooENkeEUudhs/DY5i7FRl
 jbi9Qsk1hRjW8RqU/VDjUc60bwHX5FKwzUpkmxwJNyQBqBjz18Zu+iRWcb0KeeE3qhM4XravwCA
 yywxlIUZMvfhfxv8OcTf5OQ8eP+QYjWW5TA2uU5f/cDsxWmvsPOs8C/1EH6f89WGI3xdL73UbMU
 AzLKb2KeqguWSjDvNiubFWyEJBvdTOE9gBJU0ET9rfyva3QIFikFLNV6GTgfLcfK3oW4fVmGaG+
 kXe+CDjhmBzH5x0BYv9PR3IOxfvw/aznN/J3Sr24oPcgTqiv93HMiYO6AN8FFwlgLg7z0xfgmUn
 ULT7UVrYwm+IdWNiCFKn6Hvxx5oWMMaHG+vtP1OO+GtyCCJmh8QG9FaYYBu8iU4bOk1D9xS7s5Z
 9PjVEsgrESdbqe0fTd8ohrWb5zlBygLWXdNgXXNuwYhnmjyoIFUYF2FNck2uonR9rcRlKe19SA1
 55ZJxyOM66ddhy05IrPhJu/rksAlhXH3Y/rVqGj5NeCw94SwhUtbpBIws/RPtvd2rniG6o8qi99
 4L6Nk2sBROTUyBbGaZ303EBGuWlvKBK7kBOlgpZSBEFVb+z7sciaoH+2BI4EEjKSx8zbJXgk1UH
 O4FnWL6tFPHMboA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: BzUqcLid5jNGciQrsmc4YuNZIyFMOlZ9
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1000d4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=V6RR-oeNsIA4BCxb7ZsA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX5tvpxv3Ck16U
 fyDDnhJ6JtFD5h1l8Uzg41oL4mpM4bPCaXItYkbqwk5hC97Ma8B/KprlRyTtsMnhVY70++T2rlN
 lBOfKzhygm9Mr7ACICPuRZWVlBLxaZKbCyTPuSn7YPca26VAtWvFC3JghaLNzivFC4IFuG9cQDz
 pCdMMcS1aCPbMO33TyY8ziQcBJSP/tWCmZKLIfPjxW+6KNOMy7/jJgnkaqEMHRy3rbTmlnHWssL
 zE+1z6EZg2mLAe2haJsaPUIvURKp6xD6B6MQGT4FFgZ47rP2JrA5w76s956sjxSVI4Z/lA2TSiq
 AWClQhuX5M2LiarMXIN3sujH3eCKkFIuK1jx1rGf3Naw6p2L64LzpT1K3rJvHR3li04ofEBW1kT
 HU9OMD0V64gcs7PTontkJ0FN7cGnzFDiFhgYRLajeL0rj6XiZHnmxJMs6dEdPSle1+NrknzhYw8
 8YrtMIhkV9QwRTlci/g==
X-Proofpoint-GUID: BzUqcLid5jNGciQrsmc4YuNZIyFMOlZ9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX8lytxUBrXTC3
 KqfwdsXluLigPhnSmlkjbrXNh0nF2HlPSao9CLXoYBaSnX7XtFbUAj5nsSTsc17tbwhVZEfkNpH
 12f71ljAPVgM7GIB7U8wEgLTr/qkQgk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

Add the RPMh clocks present on the Qualcomm Seca SoC. The clocks are the
same as on Nord so just reuse the existing structure.

Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-rpmh.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/clk-rpmh.c b/drivers/clk/qcom/clk-rpmh.c
index 68640e5904a6484a37d48124f9d253d15c9602e7..75abd519f9e7a06da64cff5b13a5e8e890122ca3 100644
--- a/drivers/clk/qcom/clk-rpmh.c
+++ b/drivers/clk/qcom/clk-rpmh.c
@@ -1155,6 +1155,7 @@ static const struct of_device_id clk_rpmh_match_table[] = {
 	{ .compatible = "qcom,sdx55-rpmh-clk",  .data = &clk_rpmh_sdx55},
 	{ .compatible = "qcom,sdx65-rpmh-clk",  .data = &clk_rpmh_sdx65},
 	{ .compatible = "qcom,sdx75-rpmh-clk",  .data = &clk_rpmh_sdx75},
+	{ .compatible = "qcom,seca-rpmh-clk", .data = &clk_rpmh_nord},
 	{ .compatible = "qcom,sm4450-rpmh-clk", .data = &clk_rpmh_sm4450},
 	{ .compatible = "qcom,sm6350-rpmh-clk", .data = &clk_rpmh_sm6350},
 	{ .compatible = "qcom,sm7250-rpmh-clk", .data = &clk_rpmh_sm7250},

-- 
2.47.3

