Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200457;
	b=Yx6LsMbDmltuRFWXNx/t8VjT8aFOlC4gXPdOPcE2zX6dN5ygucx8rA/TnF195XpNGz5E
	 DBLbdY5IPkoAgM1BIOi/CiV0Eu9zSBOoJcL+IMIBQheVXlZdu9HETI4rAF2hecOAV1n5U
	 p2Stn5IWGRJHDeJToGWfaML0mpqdCW0EPukWSRx+Kc7iNwcKjrbukbdXS7jNUu3xuwoj6
	 cXDfQEwo6gggoz89RPb4Z+zeszKgm6HpUWtZbfH4jhjN/TGfAPIdLXeXTPTFq/+EpPgG5
	 B4Ei8a0qkXEIjb3IiMATsmdCDrM9fAI62RK3zzxWbJT9Ynit1OPv4vhbzg4I+MBSzVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yw3IB1vrryucRduKdezDCwIzq8wRux9TiSfdud4igCo=;
	b=t6sjfdomjldbvCXXSSQYAkNg9ISthq48DX6P3dIFTr0DCw988mEEX9BjvXV42HwaJ5+4
	 TxbbK15eV1ude0bYgC5OQkE6CG6NQ+Gxip15re2MF2IdqUtKIHmSwJ1mnWIkrxckqDstb
	 MnVFJmE5mtANVfLYKh90ZIgVH5KgR7ScpfdNA3v3+AGTgtZe7KFReYxLgAKXnfAv+CLGG
	 McBiCjNcm5mf/hiNG3QCoiupvlotfS13txcFnI544vuzxjUY8sW3yvvR+DTXx8FjAPH/U
	 mkN/M8PRijsBxZHCA60WF3sUiZvUkGiUOFFE3jtX1zQGkSLLSu/6CDngEEZ5q5MHJLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MKvB9iXV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dCCmOcN/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A401606A6A3
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A401606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MKvB9iXV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dCCmOcN/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qBvA1566313
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 08:34:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yw3IB1vrryucRduKdezDCwIzq8wRux9TiSfdud4igCo=; b=MKvB9iXVReB7pIGa
	kl800lad2Y797RKK9HKV38JdrKMgedsT8gWIWP78hy+50Lzhw4XznBwRHGG90mn6
	jXzV9JjB5WdwveDNv+lbhRl7LtEb9SDNQVGGZIJMxT/xZncZIrENHJpumnWcQPcc
	iwWsT7p0FM436A9lCvzIfoPHwBwXrfzUkWO3LjAlPS83G+UjOj4/FtPVqeYv4lKu
	ioJxkKxzfysQgxmv84cap1RDgchBdiGNaaWyU/GG8ZDwp1I9VribbuRklgri7y1B
	p/zh/lHuGYrl88aBCS0ZZoZgBMwNjaThGGRCR+yYjG3sRfAzC4uO1hiAhJtI9cRR
	jsMFPw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8ajcf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:34:15 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso1721366485a.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796200455; x=1796805255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yw3IB1vrryucRduKdezDCwIzq8wRux9TiSfdud4igCo=;
        b=dCCmOcN/MkEXCB2ciTXJbZylxVDvCTChJjruMXQRzymjTpv+Hqwzkv1uO2voYagR91
         K7SW8Lk+rEL9AjBnSYzIHnLbQfANd62mCc0Ce6k7p+QFrmyUcfQrkXDUov7CLC/yVnCk
         pOdGm0nngLg+4klLPh4Jf5CHKE/o5P7HV2llu9kVAXn38qGmhCFYL3vhQrPTfgVi6V5a
         CrrlWYF6ooSwtxbBEr35fq5PMzdiEL3QPLyYd48Rmok2jPJCfhyxnQrQiDIY4uznVcN/
         ONWzoPaohqCyU154IdIiklg6qr1rMjfJ+YE3ZAsPmkaPRrEE3fTPGz6Xvuw809IAe7CF
         cVYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200455; x=1796805255;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yw3IB1vrryucRduKdezDCwIzq8wRux9TiSfdud4igCo=;
        b=cywQpcSRIdZmBwFgs2qJ3f73BfHuldznG6ARWHi/hMoTquYN0kQbGS2uChUs+1waAt
         sq8wuv+Gc58VF97M176xuX7tekhtWDkmcfaWuln0GeXm1Azsy+fP+8w/8gtlfZtaQDxg
         s+1l/lNSHED7AHpF+XO1T8nfsKynqLRIqDIq0C+0V59To5qADDz/YfzbZZN19fzHMNx4
         kkM+TUcOMSxbfYT/g27js0iNS1QUFgYP8m4o5JM4/6YwMz0wFVQZskhPy6hPpKWzX+bT
         UigmE1WhFV9NXjL4cZYD2Vr1RHRmjSGx8GE22/CWtr3ZCA+y29HgdY83FErpqDXwWs5r
         62tA==
X-Forwarded-Encrypted: i=1; AL+hErGzQrdPLVF94ZMZSMGGsCM5m4/YW/rjMHvXr195ASpbyrMFOlvBRrCtktlzzIT9OKUnAUL6IoDGKPN0@vger.kernel.org
X-Gm-Message-State: APuU4Z//tYp+S8E1treTXBfKm/U7FXMfqeTql3jHqvYM6kyGWz0W+ZJu
	0ndrIxA13x2+z44PDQFnEZ63BvaBrCTR7YTEHP4HsmRIDVPX1MPIJT9tSYNG9Y9UHFrx4JLZvpJ
	B7cHL5JD+pnnn50l1J9rLOoPDBIipA3euTRehFI76DO0PacC0wAL39+OAhul1wyQ5
X-Gm-Gg: AZFdTZcwCq0BzJ4Qks+OtiAa1Yg9UYVEsk3RqHaD1bNvhpFwJDtU7dQjs4IdWfPL1+6
	+Ne1RWGI1PxK1rSDmsO39kjT9iYEI8yE462Q+FfdwpB5mbWJos8jbBrXWM76OeXxMkrtraq+nFu
	xx1FctEoPnfeJrWZr4C9XLDxwDJPMBNSMELi3QJTULjqprsUg39TcVF1wovg8HwH3vw7ckUeIj6
	zL/IKVvVQ9xaJfBZtCZ6RznislYKHBxeO7gn/MkOfgduivaUBjpQm0tpU1oOBwpwa4o/OzsEoNr
	YY3MZddofJvUvi6QyLRPg/a0UpW47OocMDSCv4Fp0btYHMXUQGYYJAcXEm6EOrC70Xqpvs911wW
	gvuXqxKLtvcAJGmhQD8UBikkGX1DwmtrduyCQfVqpwfcObRy/XzexsEdwbe1AsZSezn47Thytnd
	iWlLHjIaQh9fg1b3q9VS4AMPC9buCJsF6Fu9Q8XD5543K/7j3nS8RwweRzlw1Dkg==
X-Received: by 2002:a05:620a:458e:b0:949:5dea:16b0 with SMTP id af79cd13be357-949bac9bb0bmr7737665285a.81.1796200455018;
        Wed, 02 Dec 2026 00:34:15 -0800 (PST)
X-Received: by 2002:a05:620a:458e:b0:949:5dea:16b0 with SMTP id af79cd13be357-949bac9bb0bmr7737661785a.81.1796200454617;
        Wed, 02 Dec 2026 00:34:14 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm601416905e9.3.2026.12.02.00.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:34:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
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
        Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
Subject: Re: [PATCH 0/7] dt-bindings: pinctrl: qcom: fix issues in pins patterns
Date: Wed,  2 Dec 2026 09:34:11 +0100
Message-ID: <179620044930.5020.3927372950050993951.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMyBTYWx0ZWRfX4YDb3G1uQ7N3
 +Opp9n+c50UaIRPTQX9wvKcX+HPMBE7JIlbk60cD7GN5lI/x+IXvooK+/Rzw4TQNsvmlSfI9orP
 DagHxFnKPDMAYiIQRk7qtDpfo1nIlMo=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fd807 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=gDogOLyY-4KLuatRMjsA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: wis2oYcLr1_SuEmV8iWnINzP2Nba_VwG
X-Proofpoint-GUID: wis2oYcLr1_SuEmV8iWnINzP2Nba_VwG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMyBTYWx0ZWRfX3THPfuS0I4Tx
 tMUO6W0GU5wYCH71zilaK3apW61d9m10hKFTubyRFz1uHpakhNClx70pmkheincL7OIm+qOYwz6
 FE3GCtrJPu+ywyiJUPwDgp0rARVg0Kjo5WdVMYr1/NA84WALznf6cn5hhuVbZ2nzAJooeazOv59
 aG95G6TT68akV5UGXDpHg2s+XZ/XWVQZmUP65Fh057pFLgkYf8uMoHsJiKBkLATuU1epu8jm+vd
 iHodyDKxRYtCO7II6ggwNEGRVZSsWjNWwNwcfOUke6if0I0zoXAjjkD1N/KUoBQA2XtFbM6djBk
 1jfXEA+u7EtyRTLVgCSoAx3/UJpmWg13BCnqH6PxqJp8wAszLr57eGH7P4zTN1OjhMi0+qH+oS7
 EBE1Feoj/XcykY8iQGlnHDat0GREqFhpKqnayzalnArRwEkOt6L0If0pNEtLqv4T1PTeRseI5NC
 FHDHSPPC6UpIbfcL+iQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020033


On Tue, 01 Dec 2026 16:47:50 +0100, Bartosz Golaszewski wrote:
> Fix several issues in the pins property patterns across DT bindings for
> Qualcomm pin controllers.
> 
> 

Applied, thanks!

[1/7] dt-bindings: pinctrl: qcom,milos-tlmm: drop nonexistent gpio167 from pins
      https://git.kernel.org/brgl/c/51d29b7964cf64546874329176a5e0b47c2841ac
[2/7] dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent gpio70 from pins
      https://git.kernel.org/brgl/c/27d8465570db8313352a86db5acf0f970a2dbe92
[3/7] dt-bindings: pinctrl: qcom,ipq6018: fix the pins pattern range
      https://git.kernel.org/brgl/c/2e52e0a65a791fd6f44e3ab5e481aa5eafac45a3
[4/7] dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins pattern range
      https://git.kernel.org/brgl/c/a7b1e45bed662a5b8292e3242129d76522de7dca
[5/7] dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing parentheses to pins pattern
      https://git.kernel.org/brgl/c/05c185724e4b6e9d728c1d923fab75d1f1120ae8
[6/7] dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the pins pattern range
      https://git.kernel.org/brgl/c/561487f66f0f3fe76dac0410367df18fdba6de3f
[7/7] dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count
      https://git.kernel.org/brgl/c/83ce5ad7e1115b39f71fdd961da6b1b05bf2592b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
