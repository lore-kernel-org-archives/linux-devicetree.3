Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140215;
	b=5WYe3gVHFjyBG/5yUhXPlCEu9AjdT+a9WChSKGe7/ZbR5yeWGgAK2o3ZR0Tjdgzrvema
	 nYhx11DJtf1kuemPiLSlMIacC+k9QV1HqKmheTIzgw8A8fQ7vI4F48dob2cwCVEA6PlWD
	 IPNxlpGlih3aGyVUIjtgXZ/mIYEutDCkGjP6jd7ezHOAwNtTFemj8FihCqmJ+uNSR5WQ5
	 RZlArXHlf+vhJ0N1EEtwIEBn90jrAzIlFe2skOGGftIS4B6qVZTW4aehYowzVxc2TSBIp
	 riZYF2Hs3U1uGDQLP9m5q2ttio+o9hv2E5qHNAYLb+EOA57GNfwX/Cm5upkdSA1qlEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=AqnsyW69y8cTDyIz3WU6bj6ZbBpBaK5rmjj6wo/FlLI=;
	b=s2tIDPL+GB+ArhTzWWbL75fpn/8v62b3j6X1tWvBbtSsAehthvK69FpBQjduoFVcufGS
	 maS0XJjjOtQg9oQaH+1Q0Aq4yeRClXP7pAxkNXiNEV65nbUF3f/YA0REfI0w5U0AiOQOR
	 5mff8be15z2GX1HEeoxMojWhZ3Tz96U2kGi6mAlYfPyE2sNbWrPYbAOmk7xHKJuIckiVC
	 BVJfG4bTRjbCu1dbNV7Xr+tnxvXBs+87TsNes+4Qnc10uV+nBGgKyvuqszQFKWIjFMaq8
	 xssJeWYL7IGR+NHqOi5P68pFPybmAXYEvUh/o9AKRcrn5mT13tp4Aw4ZlWIP/40bs1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PV3hWLxb;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C32E606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C32E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PV3hWLxb
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so2149301866b.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140212; x=1796745012; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AqnsyW69y8cTDyIz3WU6bj6ZbBpBaK5rmjj6wo/FlLI=;
        b=PV3hWLxb3OKDAk60wW9jbL40y+SI0EaGPfcI1PODRyv/Hsw6N3mxggBl7lpPdL8Bxz
         B95Z5ZZCk/KVWNs6vJVv+CS+YrqmmuLck0pjJzTNer+1CjEByo8xaUG7k9QAyPwSi/LT
         z4l1Ejr64snipv9HmAljmm+9yssyo8jacDu3te7j52P0ETQhimWJxg6K7OIC+tqhJ10I
         zyTarrLSd8fQXhG6P5vBA3lpessZ34bfiuSbO3BRwsTYAUDwxt+diOs21JqYpIqogm9e
         s9IAb+AqDc4lGojaymfTaMZFk8h3mqp+KhDCt86LSZ/IIn0tv5qEdAr5l1PqqqkKAhwc
         MLHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140212; x=1796745012;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AqnsyW69y8cTDyIz3WU6bj6ZbBpBaK5rmjj6wo/FlLI=;
        b=DXB3FeHkokpJ6ERfyzsTC209HdfynA2zWhIxFgtIEAqKzaDJvNhjrDV/l/Vz3Lu602
         vDcd3JVvYeVhipKVAj+ZZMHVF+JiXfMYgoQK0Hyf0P1ckdvMF8t7Q1NMrlLB1ARTUdZX
         RwqUOoJLYAerr6+aF4Th57EGFR53rSiFxKcU8gSzuaoqSisTQUk6Pghf/PbVzKT2motf
         t37g7pxDmvZNsmXLCpzO3z2VL3gdj7twOF1or9ujjVXQBwTxtFYslDxjmgvKLTwfFuXi
         RbEVkecMBgiqQaB4vrXizi0LuXLEtNDU6LyjpFoDcr1E+iXd6hKfk0qSQqfxum3PNQv/
         CSOg==
X-Forwarded-Encrypted: i=1; AL+hErHu/H6Svovnf93pKKecvwcRyJPJtGS007gZfLyPCQs7zdgaZoXR96cgTcv7ziqrK34jc+IIgNAfBvbV@vger.kernel.org
X-Gm-Message-State: APuU4Z9DwsRN/F+cR8gKgfatNiEAbwQ+Tm/eizrMs+aQy9hRyjT3PnF/
	SIimzk9UG9XLS+NEaj+zl9x63Evg549prdv8irvN1bbH70Cv/wn+mXSej9erVPoAeGA=
X-Gm-Gg: AZFdTZdsNLWiaja9ytqWAlOwa6jf9T6CsGpgF6mRlF2d8FDYJHLxREQ/580mnFu4fV5
	rt6oTnNzXnqDtOSwTcoI+sVJt60KX6lAWZdyHHo0qPgL/eLtP3OwPqnIC9K3xdSPY/PR87g7gKy
	qWqNJIR0/RU4yEInnGp0EjarEl+Q9oSavt3CGqS8Ymr9w/Y/t4g+xb6H0NLUrEjga70XNSrUlcj
	NvZ7IWh0L3DBlXbcXj1p6xaB7d/+VgOsFd13Ke1jomK7UDSb47osJMNgoHnaIfVvy52sKsPCS/h
	B+2TksSzBY2pamrIi9+kaPAD7QdrnkORH8p8Hlo7L3e9YASiT0NMXtMwNRBdhsRg0PU50J30STO
	mnC4nk3PARve26m2KPQCtOtFWrrNQ1YRTQ91zwnl06vj10ZI/QN81SzVzTBmAL67lieOXHyYyES
	fp810CR4QDJb1BvzWbW4nrkzY6Cx60809JtptKWcpYtz+7Ir9M38jSLBkk/LYQ0xFHqkDhtcFge
	uBG25VKZiGSfZQe0krn29ZdVFFwgZ6hh8leNWrz+L98qzsviS1GlBi9IghlWKnw0uA9Cqlr5UGu
	c3zrxhjZvwk/sc3r5aPmrS/EWRJs+ehzeppysixH6HlVm6jLWJLDBhDfTn0zahTup9pOjc7/uw=
	=
X-Received: by 2002:a17:907:8e95:b0:c46:9745:ac13 with SMTP id a640c23a62f3a-c5131a79f69mr3080483266b.32.1796140212561;
        Tue, 01 Dec 2026 07:50:12 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm286373366b.32.2026.12.01.07.50.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:50:12 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 16:50:11 +0100
Message-Id: <DN9IKE5D9JUJ.3IB3FPSIH4RHU@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <linux-gpio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Sricharan Ramabadhran" <quic_srichara@quicinc.com>
Subject: Re: [PATCH 1/7] dt-bindings: pinctrl: qcom,milos-tlmm: drop
 nonexistent gpio167 from pins
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Bjorn
 Andersson" <andersson@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>,
 "Linus Walleij" <linusw@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Luca Weiss" <luca.weiss@fairphone.com>,
 "Sivaprakash Murugesan" <sivaprak@codeaurora.org>, "Selvam Sathappan
 Periakaruppan" <speriaka@codeaurora.org>, "Rajkumar Ayyasamy"
 <arajkuma@codeaurora.org>, "Konrad Dybcio" <konradybcio@kernel.org>,
 "Martin Botka" <martin.botka@somainline.org>, "Srinivas Kandagatla"
 <srini@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com> <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>

On Tue Dec 1, 2026 at 4:47 PM CET, Bartosz Golaszewski wrote:
> The Milos TLMM has 167 GPIOs (0 to 166), pin 167 is UFS_RESET. The pins
> pattern wrongly accepts gpio167. Limit the pattern to gpio166.

Whoops. Thanks for fixing this!

Reviewed-by: Luca Weiss <luca.weiss@fairphone.com>

> Fixes: fd7dac34fda4 ("dt-bindings: pinctrl: document the Milos Top Level =
Mode Multiplexer")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.ya=
ml b/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
> index 0091204df20a0eca7d0d0e766afcb8d08042b015..f14cb48edfbbf0690df167721=
c18279d347bc5de 100644
> --- a/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
> +++ b/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
> @@ -57,7 +57,7 @@ $defs:
>            subnode.
>          items:
>            oneOf:
> -            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-5][0-9]|16[0-7])$"
> +            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-5][0-9]|16[0-6])$"
>              - enum: [ ufs_reset, sdc2_clk, sdc2_cmd, sdc2_data ]
>          minItems: 1
>          maxItems: 36


