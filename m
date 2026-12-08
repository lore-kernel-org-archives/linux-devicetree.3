Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725391;
	b=iEHFdDfM9T/PfWKacD8PWg90WIcVcq7rSHF1XwWzJWH38Ox0R09L8vZI1NhlArzC6Xbt
	 wINgEHwcFodmSBYbi4oPq+ZZuxnswmqUKfFpLL86VJPV3hv5B7xBw8p/yzRTx+8TqUxFp
	 u6Ytg56dklH0KYa4/yZIpx1BvHeNO3K8C/WDoMwl3oKv+A1xV5fonBvBkQPkRxQFVWMJy
	 QgNQUMh3UYa5HRg40Mml1XF51FATFTx+5vAEtHI6TGDEIwqzDU7Da0SPmhgMt9EC7X8lI
	 G+VJEiv1+T0M7wVSFUpv42CzulbscjKH1wj50oo3TCQaWepshXAiqCEFqsl6LwQURsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cAsKw/EuUH6XP5H37aMlhEq0CAcyS4+vL8G4rJyPymU=;
	b=xphE/WEk9yRB6HBfuUdTepm8q+j/T0Pn7+JumSlGyDn6t+3tj45BhtWUUQNrdHzgno4G
	 w6rO52Ecf4REAR18B+XaZC4pmLEsi9l248PmqUwhBAxbOsJ8morK5bUuJCYXrZ4ijFqQX
	 EQmXZf+QUDW3/SfyJJtD7EEc3UNKEdHjIXTQZF9gRUFDs7V0FpDfFlQAdLLsql855cNzl
	 cSX4YgnYVJ6/CJAqPwSudZHC2Pl9YAHIfSKYVw9yjJBkuuZ3ejdx5+1iKCEfmYZumTS4U
	 S/11X/msJJRbnX1EJzqJVgGoB1umL+OUJVHKPlLII2FevcqjSp1guNTgKLMyx/Y4amw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=inHQiUuA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cOkDLHtX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069C0606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 069C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=inHQiUuA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cOkDLHtX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OQ1H1432557
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:23:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cAsKw/EuUH6XP5H37aMlhEq0
	CAcyS4+vL8G4rJyPymU=; b=inHQiUuANYyL+kYM3xMVGQ6EVyGKNjwRaRmx6MJH
	joqFKhgFOQyYGB7yrSHTHO7AsnLQhnATLygqit27A+MDcZNGyCLXud4GMgbiOs9B
	RDq+TLoixyUBViXwFOm/snze6DC7BySfTcX0U4lDHE39OGQz2z/bUEDoh6D29sVN
	WHiK7qvULV02a/ZNp7G6PnlEy0HMRTtyR7qgKSFOpjdlZ5wHisvXHVCQqAr+ngKb
	6AKSeYFUIF7P4K+1E6IfGfXTQC5sR1Mwk4+NDb+zPsj+OHcRB0BV6csZtOkoM4TZ
	cuHGaybZ9g+5aauRRxZPFJrIDjhmEuiHTWRDg3PoqSyHrw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8n8e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:23:10 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc4149b885so3332404137.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725389; x=1797330189; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cAsKw/EuUH6XP5H37aMlhEq0CAcyS4+vL8G4rJyPymU=;
        b=cOkDLHtXxil6ETDGyBBUYXHXB0Ca303xHztJMWtE5cclKSbzzHYT+y+/pvE8RhFL3u
         9IdxRihj9hzVYB6nR0aWntnMZRPKbl0sgo69ioExPjjbmjqv7TJN6WMRi6LuD6adrkNl
         NPlJmlDcSVf2EAf2O+QW38wIipf8Uu6cjmEWoIjQ/7PgggDjtfLc+Fov4QX5mBUIw4N1
         RA9mhHN/F0z10dNUxjOPY/Hn/L1rP21NPc1/cHS39EnVZVrvdJbCoAuVG8AnYDqolA8V
         sNmJFuJUp6j1j5ePyV7ouTzMkxfD8nahgFZTDz6wKcIXzxCkAvGbRf8MWtENTfXEOqeN
         FyCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725389; x=1797330189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cAsKw/EuUH6XP5H37aMlhEq0CAcyS4+vL8G4rJyPymU=;
        b=tbnB+z/mki2yIcSuEQuG6M2lWYvSpb3U24ez/lJpFhl4EQe69jYl+udoGh+UDhCeNp
         WBCUHr+QKi04BsNOcm3gJ6c+DxI05Mai3BOwM09lM5mMwbeZZNGhEmFpg3kHe1ePA1em
         5j7T4sfkoS6nzm3tZ1LmvGMQTpflW0UFMGew2yjh2RGekACjCTZRHB5HcMaVkwdfIi3b
         vfyZuXa9yo+H99TePOZ4FYYknDH183qDKHD0nB2e6HYUauMal6f1Kuih0WBSKnkBtMbF
         q2PApqLBYpOzye+iN2A0YbKoj8zXxOsQV1B+x13y1gya2LddYqEerikkOSt0RejY4e0B
         UReA==
X-Forwarded-Encrypted: i=1; AL+hErGE+SbLm2LOFNNoDL/Ekr1deSR5VRZ1d98nIIygaMRb0hJwqppLXVhy8B4yuFzUp2UUT01PY+ZbQAZ7@vger.kernel.org
X-Gm-Message-State: AB4q+uFgndvR6peK2GXDCL0hNyjP/CESIsIBE5XdHIOalYAz2ADtDsqV
	NxUJ5bgKrJjNr/tvn/bGNWk4vbWB68SYDSifgvzAf/lbDPS8aoF3HroHdhgIAujxOq+Cc+FZWwF
	f2pRSjc87o9ugsDz08onB5qA4aWKksKJGO+pGU6JXQKSZK2ku3zTC6R9//Fa8RQ9L
X-Gm-Gg: AZFdTZcrJPIGJ3yLx2FqGzV903GLNyOAjPHwbaRwiz0CkAkKiETDjKjk0HpSQI4zAad
	ZfuJs0tKDgSCIKPLIdx8gMJTrGBtME/GLKPC1zpd9KU0DtaaAYbEiet5D69wH4a9uEifcRYbueP
	9oCBwM5OIfhoP7IRUlISliLej5v5wUIzu5Dq8Yz7OOv7mt/gPcdQFwliv13o6yvsgQ6+LI12mUG
	i+cqZBYtw1DpkyMI5a+Zmf4g1nq9LD6J4mQfzPY8Vm3zuzZPSYvi2X9MvNeekDOdj05SgmDdBcN
	yP/zo8q/yWQcSVeZrnUv3NR4jU2SO4iwfOIXWoTELnoFYUyRCViLmhBsuSbTD40rT4+LuzspJXf
	oWJTXihcYbkTjPP5JF6PkoNgQtWNb+CoTNsZmF6Yc62EqWSzCb2cAxGBMOBfVRw==
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr6732307137.37.1796725389023;
        Tue, 08 Dec 2026 02:23:09 -0800 (PST)
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr6732282137.37.1796725388367;
        Tue, 08 Dec 2026 02:23:08 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm30775076f8f.52.2026.12.08.02.23.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:23:07 -0800 (PST)
Date: Tue, 8 Dec 2026 12:23:05 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, coresight@lists.linaro.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: eliza: Add CoreSight debug nodes
Message-ID: <5f5vwnltcs2kprny7xgidbv57j6no6hmk3guyzubxeqgskomm3@ppki6wodszoz>
References: <20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com>
 <20261124-add-coresight-nodes-for-eliza-v2-2-48926f5a97ed@oss.qualcomm.com>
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
In-Reply-To: <20261124-add-coresight-nodes-for-eliza-v2-2-48926f5a97ed@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX+rJGO7dObBLo
 wQVFyptxCwS5mSeAOx69ID61wt8r1p8Yg94GLqEILLtunLB3bqLbjny5i/tie5DGLH4MI0VWK/p
 wqMcWMkQPfR3ntJCcXOlJ++Dks3MHxI=
X-Proofpoint-GUID: HPhd_NBBSQkB9pItbm0EwzfbiuSSVxr3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX9qnpVwH2+Am+
 fL4eO9CV2/8zUuNMWjvCF9kyOoIS+aB7SVuQmsJrLI7/+0FghC901IiBl7ngm7SZC4UpbCE3zp4
 b1MNZR0YLqYXcL05DWNWjG8gGTmLocfCxou83xbiORJz6UIHlh6hJwJRQlTsVlu6ozwv0buNKTl
 5M1o8CNaOm5z4zy7DcrRVBZBYBkhXbyRTY4rzReYy/kGcIZ0EbsaepUdmgMllIeJVF+Pgz3k80z
 63WiSnNrs6TpEFCbNDzaJPXOFnAKHZ+DuDCUJbvgz7I4CoqYAhaAYA69/lTbd7eKxRhnFkOy/m9
 Ziu6T60eQXG9Di8hsVtBWXPNr7QDdGsZvsxBfa3mZfsUm/NsyIJZPWVHORmVTtFVImb7wDrZ+gn
 Wt0VEumxamBTaVrpWeoE6dVaZd+MosAVyYl5XQMwUE9KdkK6ny/980LN/g8BkDYf42VzfayPmns
 h8B8u6csHxSZ0V2aPoA==
X-Proofpoint-ORIG-GUID: HPhd_NBBSQkB9pItbm0EwzfbiuSSVxr3
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17da8e cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=A0wLUMQl_4Pqow-QvIMA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

On 26-11-24 18:35:32, Jie Gan wrote:
> Add DT nodes for the CoreSight debug and trace subsystem on the
> Qualcomm Eliza SoC.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/eliza.dtsi | 2137 +++++++++++++++++++++++++++++++++++
>  1 file changed, 2137 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 4a125ef386c0..f8774d1e615d 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
> @@ -33,6 +33,36 @@ / {
>  	#address-cells = <2>;
>  	#size-cells = <2>;
>  

[...]

> +
> +		cti@1098b000 {
> +			compatible = "arm,coresight-cti", "arm,primecell";
> +			reg = <0x0 0x1098b000 0x0 0x1000>;
> +
> +			clocks = <&aoss_qmp>;
> +			clock-names = "apb_pclk";
> +			label = "cti_cdsp_qdsp";
> +		};
> +
> +		tn@109a0000 {
> +			compatible = "qcom,coresight-tnoc", "arm,primecell";
> +			reg = <0x0 0x109a0000 0x0 0x3080>;

I think sm8750 and kaanapali have 0x4200 size here. Is this correct here?

> +
> +			clocks = <&aoss_qmp>;
> +			clock-names = "apb_pclk";
> +
> +			arm,primecell-periphid = <0x000f0c00>;
> +

[...]

> +
> +	tpdm-modem-rscc {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_modem_rscc";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				tpdm_modem_rscc_out: endpoint {
> +					remote-endpoint = <&tpda_modem_crm_in0>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-modem-1 {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_modem_1";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				tpdm_modem_1_out: endpoint {
> +					remote-endpoint = <&tpda_modem_in1>;
> +				};
> +			};
> +		};
> +	};

Nit: this one goes above tpdm-modem-rscc.

The rest looks good, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
