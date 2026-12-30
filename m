Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622844;
	b=V/GrL882cDFIuE/mcKX2sTyLz2Ema3JWo7FV5x1Vq3Nho4UE2XAa9IGDJPjKsT44yOp3
	 2T8YhJHugoHasE4i8aa40yiatYU4KUpbrG4zNYJdZoW8UBnHF6rutBah+4zoxwfGbiOyi
	 lYUZFhZTl/IA1kcSgqPoxXXuAoigHiXlsTGJdO0MHkZQJCOWK1pGCoK7EU9L5aNAaKOHj
	 YZ4GYoYvakELHmZjWM+dV4draGzTN0b31D1pkitNtZV13unygmv3EKcY/JPhh42m9Z+N0
	 vRk19OW+8U9zGhpRqfgkbW84jdttXxLFcLsslXy9buoCDTds+waD5pauIuvvXKntKpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FIWMVB3cld1SiPS5wAMEcMb1fIy4M9o+X57pczU8dww=;
	b=KU0qM7fyLpRLMbGz5+bbw9NEM6sJbS4A16l9moq5xdT0yRZ0UiqnOCCVwCHU/8jo7+YY
	 r3u+3ZubzNsNFWzE8qwUuhnKmpbgF5x+7DDN/NDmC42rffyRx31IDmEM5HdLU4wq2pqW/
	 pmyI2L76ykL4cu591nYutQ+zqEYWt6aSMa23KiesgVuqGjTx82g1UB+pk6n8NUul6sRjD
	 wNm+o7izyq/Aw58cGkLWYuBYIOI0m3qQGJBAAe1nXDVUTfs1d5UM5uM6NklAjIITstMGC
	 OuAAC+Apq2JBZRuVVIzVT7+sfYjm6AjF13VAC0JL2ryrYW6G6+7331NjgC8eauS1vcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l+z4mJ/m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB488606A685
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+z4mJ/m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 903711F000D9;
	Wed, 30 Dec 2026 09:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622843;
	bh=FIWMVB3cld1SiPS5wAMEcMb1fIy4M9o+X57pczU8dww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l+z4mJ/metrGY4q90wd+uEoBA/yFJI6l/u/gmc04Tk7mIkLC5B8wV0+Nly5m7YrW9
	 Y5ghMWmOUgWTjX8IxDOCpysc+2XPouyEvagYsOl6F0AxtcZquYAP0WleLZfmDb6ZCz
	 2MQBIvHkhcixi7Hr4ydMO6b5RIwtC51G2aaPLlaEgqcRf2an7U+pzwzncNII9BPV1S
	 uciOnwYNvOghwL8Q+haFQTjsSTPKVWUMNVsxkQkEgfj2VnKRe1C6c5Kt2qKi79UFq5
	 jZRdGC2G+h0oS5t7E6LcU6/fqdf3FiScYj9RLMd92O9kBBmRpK6HEIHV2G7xK2EMzv
	 CnEvV0V3SwiBw==
Message-ID: <sashiko-outbox-292594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/5] dt-bindings: perf: Describe IBM Power PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shivani Nittor" <shivani@linux.ibm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230091413.516195-2-shivani@linux.ibm.com>
References: <20261230091413.516195-1-shivani@linux.ibm.com>
 <20261230091413.516195-2-shivani@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 09:27:23 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] dt-bindings: perf: encode Linux perf internals and /pmus/pmu
  path in DT ABI
- [Medium] dt-bindings: perf: generic ibm,power-pmu compatible despite
  ISA 3.1 variants
- [Medium] dt-bindings: perf: unprefixed colliding properties and mixed
  event-code types
- [Medium] dt-bindings: perf: grouping constraint mask/value typed as
  uint32 not uint64
- [Low] dt-bindings: perf: redefine core DT status property on PMU and
  event nodes
- [Low] dt-bindings: perf: invalid child node naming rules break dtc
  strict checks
- [Low] dt-bindings: perf: use items lists for fixed two-entry bit-range
  properties
- [Low] dt-bindings: perf: inconsistent DT types and missing 60-bit
  bound for events
- [Low] dt-bindings: perf: required unused ibm,length and contradictory
  PMCx ibm,mmcr
- [Low] dt-bindings: perf: missing schema constraints and inaccurate
  status wording
--

commit 5d66064acace44a213a08028a8366a949a33cc70
Author: Shivani Nittor <shivani@linux.ibm.com>

dt-bindings: perf: Describe IBM Power PMU

This commit adds a Devicetree binding schema for IBM Power CPU Performance
Monitoring Units, describing counter definitions, control registers, event
code formats, named events, and scheduling constraints.

> diff --git a/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml b/=
Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
> new file mode 100644
> index 0000000000000..7159c1dc405fa
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
> @@ -0,0 +1,670 @@

[ ... ]

> +  The PMU node is the "pmu" child of a "pmus" container, so its path is
> +  /pmus/pmu. The driver looks it up by this exact path, which is why the=
 node
> +  has no unit address and no "reg" property. The container is a pure gro=
uping
> +  node and is not covered by this schema.

[Severity: Medium]
Does this binding tie the Devicetree ABI to Linux powerpc perf internals
instead of describing the hardware?  Mandating an undocumented /pmus/pmu
path because the Linux driver looks it up by path goes against
Documentation/devicetree/bindings/writing-bindings.rst, which expects
compatible-based discovery and OS-independent hardware descriptions.

The same coupling shows up in constraints (for example constraints/nc and
constraint-field-base, which serialize Linux's internal bit-packed
add_fields/test_adder constraint layout and custom ibm,constraint-type
values), ctrl-reg@0..4 reg indices used as driver array indices instead of
SPR addresses, perf_event_attr config:0-59/config1 layouts, hardcoded
driver caps, and numerous unused informational properties.  Locking these
software details into the DT ABI will make future kernel changes fragile.

[ ... ]

> +  Some properties specific to this binding carry the "ibm," vendor prefi=
x.
> +  Property names use hyphens.

[Severity: Medium]
Should all binding-specific properties carry the "ibm," vendor prefix?
Currently only seven properties use it while roughly thirty custom
properties omit it, causing name and type collisions with existing in-tree
bindings: platform is a string here vs an object in sound bindings, mode is
a string vs uint32 in input bindings, threshold is an object vs uint32 in
touchscreen bindings, and bits uses <first last> vs <offset size> in nvmem
bindings.

In addition, valid-events uses uint64 while event-code uses a 1-to-2-cell
uint32-array for the same 64-bit event-code concept, naming is inconsistent
across require-pmc, require-cache-selector-zero, and requires-ebb, and
group-constraint-mask, group-constraint-value, and alternatives/supported
omit required description fields.

[ ... ]

> +  compatible:
> +    const: ibm,power-pmu

[Severity: Medium]
Should compatible use processor-specific strings (such as ibm,power9-pmu
and ibm,power10-pmu) instead of the single generic ibm,power-pmu paired
with custom pmu-name, pmu-version, and platform properties?

Multiple properties already change semantics between pre-ISA 3.1 and
ISA 3.1 hardware (thresh-cmp switches between the event code and config1,
cache-group vs l2l3-group, and ibm,constraint-type 6 for radix scope), so
a generic family compatible cannot distinguish those hardware variants in
DT.

> +  status:
> +    enum: [okay, disabled]

[Severity: Low]
Can both status definitions (here and under events) be dropped?  dt-schema
already defines status globally for every node with all standard Devicetree
values (okay, disabled, reserved, fail, fail-sss), so redefining it
unnecessarily restricts standard values.

The description on events/*/status also states that an event whose status
is not "okay" is not exposed, which conflicts with the standard
default-okay rule when status is omitted and with of_device_is_available().

[ ... ]

> +      PMCx:
> +        type: object
> +        description:
> +          The counter select field. It is not written to a control regis=
ter,
> +          so it has no target properties. The driver takes the counter n=
umber
> +          from the built-in layout, bits 16 to 19 of the event code, and=
 warns
> +          if this node describes something else.
> +        properties:
> +          bits:
> +            $ref: '#/$defs/event-bits'
> +          ibm,length:
> +            $ref: '#/$defs/event-length'
> +          ibm,mmcr:
> +            $ref: '#/$defs/ctrl-reg-index'
> +        required:
> +          - bits
> +          - ibm,length
> +          - ibm,mmcr
> +        additionalProperties: false

[Severity: Low]
Why does PMCx require ibm,mmcr when the description states it is not
written to a control register?  Requiring it forces DTS files to supply a
dummy control-register index that is ignored.

Similarly, ibm,length is required on both PMCx and every $defs/event-field
even though $defs/event-length documents that it duplicates last - first + 1
from bits and is not read, leaving contradictory values accepted by the
schema.

> +    patternProperties:
> +      '^(?!PMCx$)[A-Za-z0-9_]+$':
> +        $ref: '#/$defs/event-field'
> +    required:
> +      - PMCx

[Severity: Low]
Will the child node naming rules under event-code-format and events break
standard DT naming and trigger dtc node_name_chars_strict warnings?

event-code-format requires uppercase PMCx and forbids hyphens while
allowing underscores, and events allows uppercase letters, underscores, and
dots in its patternProperties.  scripts/dtc/checks.c rejects underscores
and dots under node_name_chars_strict, and dts-coding-style.rst specifies
lowercase letters, digits, and hyphens for node names.

[ ... ]

> +        properties:
> +          group-constraint-mask:
> +            $ref: /schemas/types.yaml#/definitions/uint32
> +          group-constraint-value:
> +            $ref: /schemas/types.yaml#/definitions/uint32
> +        additionalProperties: false

[Severity: Medium]
Should group-constraint-mask and group-constraint-value use uint64 instead
of uint32?  In arch/powerpc/perf/isa207-common.h, CNST_CACHE_PMC4_MASK and
CNST_CACHE_PMC4_VAL use bit 54 (1ull << 54), and every other
constraint-mask property in this schema is uint64, so real Power PMU group
constraints cannot be encoded as uint32 without failing validation or
truncating.

Both properties, along with constraints/alternatives/supported, are also
missing the description field expected on custom properties.

[ ... ]

> +          event-code:
> +            $ref: /schemas/types.yaml#/definitions/uint32-array
> +            minItems: 1
> +            maxItems: 2
> +            description:
> +              Event code. One cell gives a 32-bit code. Two cells give a
> +              64-bit code as <high low>. The code must fit in bits 0 to =
59,
> +              the width of config:0-59, or the event is skipped.

[Severity: Low]
Can event-code and restricted-counter-*/valid-events use a consistent DT
type and enforce the 60-bit bound in the schema?

valid-events is a scalar uint64 (despite its plural name) while event-code
is a 1-to-2-cell uint32-array, so /bits/ 64 values fail validation on
event-code and single-cell values fail on valid-events.  Neither property
constrains bits 60 to 63 even though the description says event codes must
fit in bits 0 to 59.

[ ... ]

> +  event-bits:
> +    $ref: /schemas/types.yaml#/definitions/uint32-array
> +    minItems: 2
> +    maxItems: 2
> +    items:
> +      maximum: 63
> +    description:
> +      Inclusive bit range of the field in the event code, as <first last>
> +      with first not greater than last. This is the property that define=
s the
> +      position and width of the field. If it disagrees with ibm,length, =
bits is
> +      the one that is used.

[Severity: Low]
Could event-bits and ibm,target-fields use a two-element items list with a
per-entry description and maximum: 63 for the first and last bit, instead
of minItems/maxItems with a scalar items schema and prose explaining the
positional tuple?

[ ... ]

> +      - if:
> +          properties:
> +            ibm,mmcr:
> +              const: 4
> +          required: ["ibm,mmcr"]
> +        then:
> +          properties:
> +            ibm,target-field-base: false
> +            ibm,target-field-shift: false

[Severity: Low]
Should this conditional also require ibm,target-fields when ibm,mmcr is 4?
The description states that MMCRA fields always use ibm,target-fields, but
without required: ["ibm,target-fields"] here a field omitting it passes
validation and silently defaults to bit 0.

A few other schema constraints are also missing compared to the documented
rules: constraints/cache needs a dependency requiring cache-selector-mask
when require-cache-selector-zero is present, counters allows gaps between
pmc1 and pmcN, ctrl-regs permits zero ctrl-reg@N children even though setup
fails without any, and ctrl-reg@N/reg does not constrain its value to 0..4.
Also, events/*/status states that events whose status is not "okay" are not
exposed, whereas omitting status defaults to okay in DT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091413.5161=
95-1-shivani@linux.ibm.com?part=3D1
