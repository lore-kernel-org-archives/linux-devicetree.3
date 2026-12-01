Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140085;
	b=HMhNvTVNgcE3yeAEDPk0jJFLCyaIK/HJJPLDc5fRKCQdNQ6n0ZWph1FxrAks2fjtfquv
	 95dkLCucqUMhHzpV+OlhXYFGOOzIooYsAJtIC09Sq0Cw/9yOAcaZ6zCSoBYgnXcfR26FW
	 kNkfQBpQUkfBCco+RHbbeoG/LG4Hq2gua894etVf6BsZrbB2Fu2CVVQV3sqNL3T3uD/vC
	 cVM7sN0w16tFGqVn+LpyDAQPeY0kmZBD3bTs3LZlOkVBYfyilGESmzDmZZGvk3FGRgiDQ
	 hjmr6d0seaworp0p8yd7dT7vHdwFC/1XbW1ImXMpjCeNiPBWbd/WWsjzvhN3kqcVjmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5w6d7epxtGUdKFy5g1Nnwg++LCFp5f2hbxLarrTEObQ=;
	b=XbFSwtk5Iqu9HJDofh4DD5Q8UqirtsHr9SwYLK84jYOHlLHETKP4I8LhFNCeM7VxPO5i
	 kDjKRVOnH6WmHwNZDYi8gDjDRy3xHKSfcA5Qchqd5b9WtsLxv2WdnyAF0PMb8jViQWvy2
	 IN9ZzuMBjYTPwH3fVJgrOn5U0xLstFMq5LiviRthDcbtf2hmHdIYr1satMemvbkAd2jT+
	 hgXdcUy8h57DcVsDC712vzBNOrXOMkA+nL5tq4WXuHL39Tl1m86XEgEHkzoHZfTSyacdz
	 QhinHjK0HVS8ta233h62DWrpLzyuQVulaaCLs8ZvmofHzq6QA7ug95EQVJ47x5iwezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUiv82RC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XCem/8bE";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2C4606A32F
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE2C4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUiv82RC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCem/8bE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7G4k1719466
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:48:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5w6d7epxtGUdKFy5g1Nnwg++LCFp5f2hbxLarrTEObQ=; b=AUiv82RCILTFqyt5
	+8lBcSPA35Xp8/byT+w6vBJqCv2x+/DoV6dSQd1s740FZ3wlkcE5KInd6zaibKQ5
	KnLhhMo1x1WxNvMUviD6u0uXiMFGR+6drJCG3m90NY2oDYaBIJsIm5S3Ls31RkW/
	30qoK979QFlElyxpd82boQeWMLzj7BZA8687Adg6nQlfVjdwpFvlzAz9g46rPLFk
	2frWR+7CaoF0aUFSHVwr+4grL+JuSzvK3cP7QGggDhUqI7dNpI3TyOia3WhZak4J
	8TmlKrH1hfz3uhl546qJAmvGHP80noGuklGMTylTlS8HKcMNNrbpDgeLU0Shhff4
	2sQHFA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9qy1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:48:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9493e89d4f9so1560780685a.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140083; x=1796744883; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5w6d7epxtGUdKFy5g1Nnwg++LCFp5f2hbxLarrTEObQ=;
        b=XCem/8bEHRVw81cfkhkQE6lh6xrBQfPzwJmZGaRGjEJC6PGSTDMpGlBvXOJOEJ4rdZ
         91Zd+vNjhY2WO5CcWNRp5/+VeV44rOd+PSOjsEDh338V0dxX1IQQRqczVdpTYWoJ3CZI
         P6tle/dyxOZX4gKFM/9fnj/0yXOdDITkvwjkGUYXRRH7qJ8Vc1nuSkQ+F1CT4Xg6GlEE
         3D0k8GVfQPuLAhhOASb6LJ4dtZF1ggbQpMxGRLj9LkLrBzlxvOYfD+ds1NtLykQ3CJtK
         HiRsbRLjqXoETTU5wbXTZSwj7TyPI7EBWR4nVxGGIkmG4TAQK0/gCZwAyxftAqo5KiLs
         /oPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140083; x=1796744883;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5w6d7epxtGUdKFy5g1Nnwg++LCFp5f2hbxLarrTEObQ=;
        b=YfMTNg8UWcs7osdpcd/yZeiMP+SPolQkq/CMizKEFRFtRQC6Un8KZqT+nIQfvIA9ux
         aOGZmveUtcSPmESqwe4dbL+626aYrCH1FyLBfBFTBlXz5OLOAPPuvKLETaSDYdRzsi6f
         pERzTL6Yj+JvIFOg/cbLHlmCnI6/PTLkdECianE2T82v12SoXlj/R6m40LS//S3Ve9n0
         uP4PdJ/pcvzZ3behllRAKribm/QWQo3Y7JYJjo3HBTPy8k4gWJ7rVVW8qb1YXI4S6Y/y
         lW/NuS3BMk2some95idE9P+jMq/R1KlYbfNK0TMvZItDjO4OGBgUvMsq6opVrqWsKDB+
         RImA==
X-Forwarded-Encrypted: i=1; AL+hErEioiCVYs6/gKhElEa+epnsmvMh3IJ02v+YLaIeXiGMNsAqRR6jS/IMn+XBUMnTutKIVMuY1JIsU7wn@vger.kernel.org
X-Gm-Message-State: APuU4Z/jeugGU9GUUsHJ2WkrSsw40bLMQQLARTuqDU3hUem64nhZprpB
	YyxfJlPGQrb15Jif2FFi+00Lx4JffsxsWCl3FvKgxk9QPe9u5IkDF4n3Rmypj8TvIQtiTuS36lD
	7LIWinM2jP7J7UiIY5I0Lm1m2EOPvyNPFnfko/NCk4Gse64OiLd2BIQq/1IhQHrx+
X-Gm-Gg: AZFdTZcJWmj5ndpRECy1ooLonsW4kVf6ViXNt54yuOsAEqgGVQ+ouS0sud9zuY3qjrX
	Ygi6UqbtEUc10f6mPbMhx5kNWl6FRC21UJGgKxF3STN8P8O+XclIRryqA5oBOUtspqiy80zsDKm
	UGYFt4RHO4IAArfMI8meBzigZ5JOlACtoSBCq2ZIuIe8DGPJax5M9IAEreAw1b3lJ9/0s6daENe
	1KU/KhNdO764SC1bgFUtpzf0b+/sQPth+p2ufpVJmFO8wPiLxJhnCvDX7rmTIiOBv3OFVkqggO5
	HPKTyBAkOrFdnfUOuN/nXB/9NnnXDRvMRwstZ63z0gio1rhrPEOYa834YkHs/E7czUJKADeqv8N
	dt4++Cd9GPQnbTSZVxgfp1YgZe/bSaGxJTbdAVCgAM+pq+WBrhYrLnDkvLMUjXGqFNffh5WtolR
	EVnKXFXH878qu2ofB/532EoDnSZeuRBFMvIvkXTOCPQv3m7SnO05d5y5Hr68zj47o=
X-Received: by 2002:a05:620a:5395:20b0:94a:86a:4976 with SMTP id af79cd13be357-94a086a4eafmr2778319985a.15.1796140083116;
        Tue, 01 Dec 2026 07:48:03 -0800 (PST)
X-Received: by 2002:a05:620a:5395:20b0:94a:86a:4976 with SMTP id af79cd13be357-94a086a4eafmr2778315585a.15.1796140082638;
        Tue, 01 Dec 2026 07:48:02 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:48:01 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:53 +0100
Subject: [PATCH 3/7] dt-bindings: pinctrl: qcom,ipq6018: fix the pins
 pattern range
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-3-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1270;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=fleV5yzom+MBNe1IC6Tu+yYZpZXTO7eqri5eZkFZHtI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwqmxY8ru8GiZNRczpPWWymKatTD0WEIBknD
 ftOcGsjRS2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKgAKCRAFnS7L/zaE
 wxxwEACqTno1qUC3uL0fKNvrsYlHj72Js9+W55FYYTYGrwyDV+WmqcUXEoYEEHvNXLeTPu7Ze1K
 u+7J6HE4HbAWd2vqnt2Wzg2BBwXmsxycn2dM4ctVydIG3tbVaub0mG/HIvW3fdFc/5xwtDRPH6T
 +b5qPR2nFWFcUdDPcmct8TYi90QrAcOy+W75z/vcmDDSBwjmCQSXsX3YIgsg//o0MoGtW4hOpix
 hvB84e9lbzysb1r4kvk6e0x5X5+mT6fYaFd7/pPUJ+qhanntH2uxsDowQJisEMXmm1h3jffDo5Q
 xGZ4x5vmoNXUG5L93WbCCeFZcZT5kJpso1WoxTaDY3xt8NdZBiIgAZQVvjciBe62J0XWXxiYajT
 59qMd7b2pCSo+5dF3xSITdnDeTbPKIGDhbtIO0yid0V+rdd9YAXGh5AWUcoQWs9pt8WGU88R4fm
 Wy1ZIAxmw519BVoCgJ7znMxMMV4DxcKr0gt3EaXxb+wVLEo5F2hkBHv4wfhHFvXsfWw4dx84TaV
 NdXLCg6HPh9ogTKWhKlLiUvDzwg4zx7QSbNM8QoT6NFe1PG8VQrgkd7eMUQKjKP/lE9kW+26/t4
 CaJEdN1Lnp9EMhCFsU7hSfV6WSyt/hpXqeoeIciYNJ4bOPiP28yDAqcNStibts7/LkklNIFj/EB
 HeSdbfaHPEq2mEg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: xLOiIIhy4hpQAo7o-SWHC2vzRVj4xQqG
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0eec33 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=o2qMhbdVWYtz9XFdK_EA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXzK7MKwmYkOJR
 49qqx8kyvigvwmJ6bh/9QabzfuURBTqYsxWLYdnnQGxtOA54ojUGblxDQpNv6xTGb1lGgEpnlRF
 2Eom6XI8E2LuxHxHxNADeXygpryLrM0Omj6/VxtvKrWbm/crmlo0dj/EIKEdXWmrRRHH+R4He0u
 9mpNNGXDeIMZahUWqxbV3vG6TGaLYJIjqu/Im079KvX4Do09AK4x+UUOIlBSE1uOgeBNiHm6bCz
 Tgto7wjwlYsxYWCTokbGRSI4NvLknvydwGpGRPAYZPDXsNYmEGKUz9bO8z7QpxlP3kNLbLB6YcC
 iLlO1j81h44gd/0V7MRmnaivIKAxF0iQcf57AT1uUZK+CjUeET9tvb9MtTPddPJaMPWdqK4g7A9
 7QsbfEvpruhw1GJ6OTqIMW3wiTx3jCkpWaV2EMSnxjymip0dUO3Ng5gAl0M2byXBnIVEe9swXji
 8RMnwx5+nJU4Iy8hEIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX84s4iHKFny7v
 rVoiI7Z2VKftywbGIiUymxNwdaGTVyNH5XoZomS8VH6Xa5vUL4YAeQfIcMJ0fGGDqm+/UayXrt4
 mgUhGKi/FE1CNGpMgTGFH+Soh/w0jn4=
X-Proofpoint-GUID: xLOiIIhy4hpQAo7o-SWHC2vzRVj4xQqG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

The IPQ6018 TLMM has 80 GPIOs (0 to 79) but the pins pattern accepts gpio1
to gpio80, rejecting gpio0 and allowing a nonexistent gpio80.

Make the pattern match gpio0 to gpio79.

Fixes: eed1015c4c42 ("dt-bindings: pinctrl: qcom: Add ipq6018 pinctrl bindings")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml
index ed00fbaec11b05760dbe4885884066de78c85d07..79a239098623112ec7324c618f21703777c1caa1 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml
@@ -46,7 +46,7 @@ $defs:
           subnode.
         items:
           oneOf:
-            - pattern: "^gpio([1-9]|[1-7][0-9]|80)$"
+            - pattern: "^gpio([0-9]|[1-7][0-9])$"
             - enum: [ sdc1_clk, sdc1_cmd, sdc1_data, sdc2_clk, sdc2_cmd,
                       sdc2_data, qdsd_cmd, qdsd_data0, qdsd_data1, qdsd_data2,
                       qdsd_data3 ]

-- 
2.47.3

